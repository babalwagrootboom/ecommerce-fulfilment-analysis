from pathlib import Path

import pandas as pd
import plotly.express as px
import streamlit as st


st.set_page_config(
    page_title="E-Commerce Fulfilment Analytics",
    page_icon="📦",
    layout="wide"
)

PROJECT_ROOT = Path(__file__).resolve().parents[1]
DATA_DIR = PROJECT_ROOT / "data" / "processed"

ORDERS_PATH = DATA_DIR / "cleaned_orders.csv"
LINES_PATH = DATA_DIR / "cleaned_order_lines.csv"

PLUM = "#5E435C"
ROSE = "#BD7D91"
SAGE = "#82A89B"
LAVENDER = "#B5A6C8"

PALETTE = [
    PLUM,
    ROSE,
    SAGE,
    LAVENDER,
    "#D9C5CE",
    "#A6A1AD",
    "#C89CA0",
    "#766D82"
]

def convert_flag(series):

    mapping = {
        "true": 1,
        "false": 0,
        "1": 1,
        "0": 0,
        "1.0": 1,
        "0.0": 0
    }

    converted = (
        series.astype("string")
        .str.strip()
        .str.lower()
        .map(mapping)
    )

    invalid = series.notna() & converted.isna()

    if invalid.any():
        raise ValueError(
            f"Unexpected flag values in {series.name}"
        )

    return converted.astype("Int64")


@st.cache_data
def load_data():

    order_columns = [
        "order_id",
        "order_date",
        "fulfilment",
        "ship_service_level",
        "cancellation_status",
        "fully_cancelled_flag",
        "year_month",
        "complete_reporting_month_flag"
    ]

    line_columns = [
        "order_id",
        "fulfilment",
        "ship_service_level",
        "category",
        "size",
        "sku",
        "ship_state_analysis",
        "operational_outcome",
        "is_cancelled",
        "cancelled_financial_eligible_flag",
        "eligible_cancelled_amount",
        "eligible_currency"
    ]

    orders = pd.read_csv(
        ORDERS_PATH,
        usecols=order_columns,
        dtype={"order_id": "string"}
    )

    lines = pd.read_csv(
        LINES_PATH,
        usecols=line_columns,
        dtype={"order_id": "string"}
    )

    orders["order_date"] = pd.to_datetime(
        orders["order_date"]
    )

    for column in [
        "fully_cancelled_flag",
        "complete_reporting_month_flag"
    ]:
        orders[column] = convert_flag(orders[column])

    for column in [
        "is_cancelled",
        "cancelled_financial_eligible_flag"
    ]:
        lines[column] = convert_flag(lines[column])

    status = (
        orders["cancellation_status"]
        .astype("string")
        .str.lower()
        .str.strip()
    )

    orders["order_cancellation_eligible"] = (
        status.notna()
        & ~status.str.contains("unknown", na=False)
    )

    orders["cancellation_measure"] = (
        orders["fully_cancelled_flag"].where(
            orders["order_cancellation_eligible"]
        )
    )

    lines["eligible_cancelled_amount"] = pd.to_numeric(
        lines["eligible_cancelled_amount"],
        errors="coerce"
    )

    assert orders["order_id"].is_unique
    assert orders["order_id"].notna().all()
    assert lines["order_id"].isin(orders["order_id"]).all()

    return orders, lines


if not ORDERS_PATH.exists() or not LINES_PATH.exists():

    st.error("One or more cleaned datasets could not be found.")
    st.stop()


orders, lines = load_data()

st.sidebar.header("Dashboard Filters")

month_options = sorted(
    orders["year_month"].dropna().unique()
)

complete_months = (
    orders.loc[
        orders["complete_reporting_month_flag"].eq(1),
        "year_month"
    ]
    .unique()
)

selected_months = st.sidebar.multiselect(
    "Reporting month",
    options=month_options,
    default=month_options,
    format_func=lambda month: (
        month
        if month in complete_months
        else f"{month} (partial)"
    )
)

fulfilment_options = sorted(
    orders["fulfilment"].dropna().unique()
)

selected_fulfilment = st.sidebar.multiselect(
    "Fulfilment method",
    options=fulfilment_options,
    default=fulfilment_options
)

service_options = sorted(
    orders["ship_service_level"].dropna().unique()
)

selected_services = st.sidebar.multiselect(
    "Shipping service",
    options=service_options,
    default=service_options
)


filtered_orders = orders.loc[
    orders["year_month"].isin(selected_months)
    & orders["fulfilment"].isin(selected_fulfilment)
    & orders["ship_service_level"].isin(selected_services)
].copy()


filtered_lines = lines.loc[
    lines["order_id"].isin(filtered_orders["order_id"])
].copy()


if filtered_orders.empty:

    st.warning("No orders match the selected filters.")
    st.stop()


st.sidebar.caption(
    f"{len(filtered_orders):,} distinct orders selected"
)

def percentage(numerator, denominator):

    if denominator == 0:
        return float("nan")

    return numerator / denominator * 100


def format_percentage(value):

    if pd.isna(value):
        return "N/A"

    return f"{value:.2f}%"


def cancellation_summary(data, group_column, flag_column):

    summary = (
        data.groupby(group_column, dropna=False)[flag_column]
        .agg(
            Eligible_Records="count",
            Cancelled_Records="sum"
        )
        .reset_index()
    )

    summary["Cancellation_Rate_Pct"] = (
        summary["Cancelled_Records"]
        / summary["Eligible_Records"].replace(0, float("nan"))
        * 100
    )

    return summary


def rate_chart(summary, group_column, title):

    chart_data = summary.sort_values(
        "Cancellation_Rate_Pct",
        ascending=False
    )

    fig = px.bar(
        chart_data,
        x="Cancellation_Rate_Pct",
        y=group_column,
        orientation="h",
        text_auto=".2f",
        color_discrete_sequence=[PLUM],
        hover_data=[
            "Eligible_Records",
            "Cancelled_Records"
        ],
        labels={
            "Cancellation_Rate_Pct": "Cancellation rate (%)",
            group_column: ""
        },
        title=title
    )

    fig.update_yaxes(autorange="reversed")

    fig.update_layout(
        showlegend=False,
        plot_bgcolor="white",
        paper_bgcolor="white"
    )

    return fig

total_orders = len(filtered_orders)

eligible_orders = (
    filtered_orders["cancellation_measure"].count()
)

fully_cancelled_orders = int(
    filtered_orders["cancellation_measure"].sum()
)

full_cancellation_rate = percentage(
    fully_cancelled_orders,
    eligible_orders
)

cancelled_lines = filtered_lines.loc[
    filtered_lines["is_cancelled"].eq(1)
].copy()

financially_eligible = cancelled_lines.loc[
    cancelled_lines[
        "cancelled_financial_eligible_flag"
    ].eq(1)
].copy()

financial_coverage = percentage(
    len(financially_eligible),
    len(cancelled_lines)
)

recorded_cancelled_amount = (
    financially_eligible[
        "eligible_cancelled_amount"
    ].sum(min_count=1)
)

if not financially_eligible.empty:

    assert financially_eligible[
        "eligible_currency"
    ].str.upper().eq("INR").all()

    assert financially_eligible[
        "eligible_cancelled_amount"
    ].notna().all()


st.title("E-Commerce Order Cancellations")

st.markdown(
    "Fulfilment Efficiency and Operational Performance"
)

st.caption(
    "Historical Amazon marketplace transaction analysis | 2022"
)


col1, col2, col3 = st.columns(3)

col1.metric(
    "Total Orders",
    f"{total_orders:,}"
)

col2.metric(
    "Fully Cancelled Orders",
    f"{fully_cancelled_orders:,}"
)

col3.metric(
    "Full Cancellation Rate",
    format_percentage(full_cancellation_rate)
)


col4, col5 = st.columns(2)

amount_display = (
    "N/A"
    if pd.isna(recorded_cancelled_amount)
    else f"₹{recorded_cancelled_amount:,.2f}"
)

col4.metric(
    "Recorded Cancelled Amount",
    amount_display
)

col5.metric(
    "Financial Eligibility Coverage",
    format_percentage(financial_coverage)
)

st.caption(
    "Recorded cancelled amounts do not represent "
    "confirmed lost revenue or profit."
)

overview_tab, segment_tab, financial_tab, statistics_tab = (
    st.tabs([
        "Operational Overview",
        "Product and Regional Analysis",
        "Financial Exposure",
        "Statistical Insights"
    ])
)

with overview_tab:

    st.header("Fulfilment and Shipping Performance")

    fulfilment_summary = cancellation_summary(
        filtered_orders,
        "fulfilment",
        "cancellation_measure"
    )

    service_summary = cancellation_summary(
        filtered_orders,
        "ship_service_level",
        "cancellation_measure"
    )

    left, right = st.columns(2)

    with left:
        st.plotly_chart(
            rate_chart(
                fulfilment_summary,
                "fulfilment",
                "Cancellation Rate by Fulfilment"
            ),
            use_container_width=True
        )

    with right:
        st.plotly_chart(
            rate_chart(
                service_summary,
                "ship_service_level",
                "Cancellation Rate by Shipping Service"
            ),
            use_container_width=True
        )


    st.subheader("Fulfilment and Shipping Interaction")

    joint_orders = filtered_orders.copy()

    joint_orders["joint_group"] = (
        joint_orders["fulfilment"]
        + " — "
        + joint_orders["ship_service_level"]
    )

    joint_summary = cancellation_summary(
        joint_orders,
        "joint_group",
        "cancellation_measure"
    )

    st.plotly_chart(
        rate_chart(
            joint_summary,
            "joint_group",
            "Cancellation Rates by Joint Operational Group"
        ),
        use_container_width=True
    )


    st.subheader("Monthly Performance")

    monthly = cancellation_summary(
        filtered_orders,
        "year_month",
        "cancellation_measure"
    )

    monthly = monthly.merge(
        filtered_orders.groupby("year_month")
        .size()
        .rename("Total_Orders")
        .reset_index(),
        on="year_month"
    )

    monthly = monthly.sort_values("year_month")

    monthly_fig = px.line(
        monthly,
        x="year_month",
        y="Cancellation_Rate_Pct",
        markers=True,
        color_discrete_sequence=[ROSE],
        labels={
            "year_month": "Reporting month",
            "Cancellation_Rate_Pct": "Cancellation rate (%)"
        }
    )

    st.plotly_chart(
        monthly_fig,
        use_container_width=True
    )

    st.dataframe(
        monthly,
        hide_index=True,
        use_container_width=True
    )

    st.caption(
        "March and June contain incomplete reporting periods. "
        "April and May are the complete observed months."
    )

    with segment_tab:

        st.header("Product and Regional Cancellation Analysis")

        st.caption(
        "Analysis in this section is based on source records, "
        "not distinct orders."
        )

        source_cancellation_rate = percentage(
            len(cancelled_lines),
            filtered_lines["is_cancelled"].count()
        )

        a, b, c = st.columns(3)

        a.metric(
            "Source Records",
            f"{len(filtered_lines):,}"
        )

        b.metric(
            "Cancelled Records",
            f"{len(cancelled_lines):,}"
        )

        c.metric(
            "Source-Record Cancellation Rate",
            format_percentage(source_cancellation_rate)
        )


        category_summary = cancellation_summary(
            filtered_lines,
            "category",
            "is_cancelled"
        )

        size_summary = cancellation_summary(
            filtered_lines,
            "size",
            "is_cancelled"
        )

        left, right = st.columns(2)

        with left:
            st.plotly_chart(
                rate_chart(
                    category_summary,
                    "category",
                    "Cancellation Rate by Product Category"
                ),
                use_container_width=True
            )

        with right:
            st.plotly_chart(
                rate_chart(
                    size_summary,
                    "size",
                    "Cancellation Rate by Product Size"
                ),
                use_container_width=True
            )


        st.subheader("Regional Cancellation Concentration")

        regional_summary = cancellation_summary(
            filtered_lines,
            "ship_state_analysis",
            "is_cancelled"
        )

        top_regions = regional_summary.nlargest(
            15,
            "Cancelled_Records"
        )

        regional_fig = px.bar(
            top_regions,
            x="Cancelled_Records",
            y="ship_state_analysis",
            orientation="h",
            text_auto=True,
            color_discrete_sequence=[PLUM],
            labels={
                "Cancelled_Records": "Cancelled source records",
                "ship_state_analysis": "Region"
            }
        )

        regional_fig.update_yaxes(autorange="reversed")

        st.plotly_chart(
            regional_fig,
            use_container_width=True
        )


        st.subheader("High-Risk SKUs")

        minimum_volume = st.selectbox(
            "Minimum eligible records per SKU",
            options=[30, 50, 100, 200],
            index=1
        )

        sku_summary = cancellation_summary(
            filtered_lines,
            "sku",
            "is_cancelled"
        )

        eligible_skus = sku_summary.loc[
            sku_summary["Eligible_Records"] >= minimum_volume
        ].copy()

        sku_coverage = percentage(
            eligible_skus["Cancelled_Records"].sum(),
            len(cancelled_lines)
        )

        col1, col2 = st.columns(2)

        col1.metric(
            "Eligible SKUs",
            f"{len(eligible_skus):,}"
        )

        col2.metric(
            "Cancellation Coverage",
            format_percentage(sku_coverage)
        )

        st.dataframe(
            eligible_skus.sort_values(
                "Cancellation_Rate_Pct",
                ascending=False
            ).head(15),
            hide_index=True,
            use_container_width=True
        )

        st.caption(
            "Higher eligibility thresholds improve sample-volume "
            "requirements but reduce SKU and cancellation coverage."
        )

    with financial_tab:

        st.header("Cancellation-Related Financial Exposure")

        st.warning(
            "Financial coverage differs between fulfilment methods. "
            "Recorded monetary amounts must not be interpreted as "
            "confirmed revenue or profit losses."
        )

        financial_data = cancelled_lines.copy()

        financial_data["Reportable_Amount"] = (
            financial_data["eligible_cancelled_amount"].where(
                financial_data[
                    "cancelled_financial_eligible_flag"
                ].eq(1)
            )
        )

        financial_summary = (
            financial_data.groupby("fulfilment")
            .agg(
                Cancelled_Records=("is_cancelled", "count"),
                Financially_Eligible_Records=(
                    "cancelled_financial_eligible_flag",
                    "sum"
                ),
                Recorded_Cancelled_Amount=(
                    "Reportable_Amount",
                    lambda values: values.sum(min_count=1)
                )
            )
            .reset_index()
        )

        financial_summary["Financial_Coverage_Pct"] = (
            financial_summary["Financially_Eligible_Records"]
            / financial_summary["Cancelled_Records"]
            * 100
        )

        amount_fig = px.bar(
            financial_summary,
            x="fulfilment",
            y="Recorded_Cancelled_Amount",
            color_discrete_sequence=[PLUM],
            labels={
                "fulfilment": "Fulfilment method",
                "Recorded_Cancelled_Amount": "Recorded amount (INR)"
            },
            title="Recorded Cancelled Amount by Fulfilment"
        )

        coverage_fig = px.bar(
            financial_summary,
            x="fulfilment",
            y="Financial_Coverage_Pct",
            text_auto=".2f",
            color_discrete_sequence=[SAGE],
            labels={
                "fulfilment": "Fulfilment method",
                "Financial_Coverage_Pct": "Financial coverage (%)"
            },
            title="Financial Eligibility Coverage"
        )

        coverage_fig.update_yaxes(range=[0, 100])

        left, right = st.columns(2)

        with left:
            st.plotly_chart(
                amount_fig,
                use_container_width=True
            )

        with right:
            st.plotly_chart(
                coverage_fig,
                use_container_width=True
            )

        st.dataframe(
            financial_summary,
            hide_index=True,
            use_container_width=True
        )

    with statistics_tab:

        st.header("Statistical Analysis Findings")

        st.info(
            "The following findings were established during the statistical analysis. "
            "They represent the original statistical analytical "
            "populations and do not recalculate with dashboard filters."
        )

        col1, col2, col3 = st.columns(3)

        col1.metric("Hypotheses Tested", "8")
        col2.metric("Supported Associations", "8")
        col3.metric("Significance Level", "0.05")

        statistical_results = pd.DataFrame([
            {
                "Investigation": "Overall fulfilment",
                "Rate Difference (PP)": 4.6841,
                "Relative Risk": 1.3642
            },
            {
                "Investigation": "Overall shipping service",
                "Rate Difference (PP)": 4.1929,
                "Relative Risk": 1.3232
            },
            {
                "Investigation": "Shipping within Amazon",
                "Rate Difference (PP)": -8.6194,
                "Relative Risk": 0.3355
            },
            {
                "Investigation": "Fulfilment within standard",
                "Rate Difference (PP)": 13.1927,
                "Relative Risk": 4.0315
            }
        ])

        st.dataframe(
            statistical_results,
            hide_index=True,
            use_container_width=True
        )

        st.subheader("Adjusted Logistic Regression")

        adjusted_results = pd.DataFrame([
            {
                "Comparison": "Amazon expedited vs Amazon standard",
                "Adjusted Odds Ratio": 3.2383,
                "95% CI": "2.2561–4.6482"
            },
            {
                "Comparison": "Merchant standard vs Amazon standard",
                "Adjusted Odds Ratio": 4.6073,
                "95% CI": "3.2081–6.6168"
            }
        ])

        st.dataframe(
            adjusted_results,
            hide_index=True,
            use_container_width=True
        )

        st.caption(
            "Adjusted for geographical region and reporting month; "
            "81,090 distinct orders across 19 eligible regions."
        )

        st.subheader("Principal Statistical Findings")

        st.markdown("""
        - All eight associations remained statistically significant
        following Holm multiple-testing correction.
        - The aggregate shipping relationship reversed
        within Amazon fulfilment.
        - The fulfilment association remained robust
        across tested data quality exclusions.
        - Product, size, region and financial eligibility
        associations were statistically supported.
        """)

        st.warning(
            "Statistical associations do not establish causation. "
            "Unmeasured confounding, financial information coverage "
            "and restricted analytical populations limit interpretation."
        )

