<Container
  id="mn"
  footerPadding="4px 12px"
  headerPadding="0"
  margin="0"
  padding="0"
  showBody={true}
  showBorder={false}
  showHeader={true}
  style={{
    ordered: [
      { background: "rgba(255, 255, 255, 0)" },
      { border: "rgba(0, 0, 0, 0)" },
    ],
  }}
>
  <Header>
    <Text id="Manufacturers" value="### Manufacturers" verticalAlign="center" />
    <Container
      id="container2"
      _gap="0px"
      _justify="end"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
      style={{ ordered: [{ background: "canvas" }] }}
    >
      <Header>
        <Text
          id="containerTitle1"
          value="#### Container title"
          verticalAlign="center"
        />
      </Header>
      <View id="df22e" viewKey="View 1">
        <Button
          id="addNewButton"
          heightType="auto"
          iconBefore="bold/interface-add-1"
          text="Add New"
        >
          <Event
            id="1d68e8dd"
            event="click"
            method="trigger"
            params={{ ordered: [] }}
            pluginId="onAddNew"
            type="datasource"
            waitMs="0"
            waitType="debounce"
          />
        </Button>
      </View>
    </Container>
  </Header>
  <View id="54245" viewKey="View 1">
    <Spacer id="spacer1" />
    <TextInput
      id="quickSearch"
      _defaultValue=""
      _disclosedFields={{ array: ["iconBefore"] }}
      iconBefore="bold/interface-search"
      label=""
      labelPosition="top"
      marginType="normal"
      placeholder="Search"
    />
    <Spacer id="spacer2" />
    <Table
      id="ManufacturerList"
      cellSelection="none"
      clearChangesetOnSave={true}
      data="{{ query_manufacturers.data }}"
      defaultSelectedRow={{ mode: "index", indexType: "display", index: 0 }}
      defaultSort={[
        { object: { columnId: "77aee", direction: "desc" } },
        { object: { columnId: "1b64d", direction: "asc" } },
      ]}
      emptyMessage="No rows found"
      enableSaveActions={true}
      groupByColumns={{}}
      heightType="auto"
      margin="0"
      overflowType="pagination"
      rowHeight="medium"
      searchTerm="{{quickSearch.value}}"
      showBorder={true}
      showFooter={true}
      showHeader={true}
      templatePageSize="20"
    >
      <Column
        id="c9876"
        alignment="center"
        editable="false"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        key="ManufacturerID"
        label="#"
        placeholder="Enter value"
        position="left"
        size={41.203125}
        summaryAggregationMode="none"
      />
      <Column
        id="72558"
        alignment="center"
        format="image"
        formatOptions={{
          icon: '{{ item == 1 ? "/icon:bold/interface-validation-check" : (item == 0 ? "/icon:bold/interface-delete-1" : "") }}',
          widthType: "fit",
        }}
        groupAggregationMode="none"
        key="LogoFile"
        label="Logo"
        placeholder="Enter value"
        position="left"
        size={83}
        summaryAggregationMode="none"
        valueOverride={
          '{{ item == null || item == "" ? "https://pyramydair.com/images/acc/soon.png" :  ((urlparams.href.startsWith("https://admin-uat.pyrworkshop.com") ? "https://uat.pyrworkshop.com/images/manufacturers/" : "https://pyramydair.com/images/manufacturers/") + item) }}'
        }
      >
        <Event
          id="11610ea2"
          event="clickCell"
          method="openUrl"
          params={{ ordered: [{ url: "{{ item }}" }] }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="1b64d"
        alignment="left"
        editable="false"
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        key="Name"
        label="Name"
        placeholder="Enter value"
        position="left"
        size={149.71875}
        summaryAggregationMode="none"
      >
        <Event
          id="94cf2d2e"
          enabled=""
          event="clickCell"
          method="openApp"
          params={{
            ordered: [
              { uuid: "0f87abe8-ea25-11f0-b575-5f93801ef36d" },
              {
                options: {
                  ordered: [
                    { pageName: "details" },
                    {
                      queryParams: [
                        {
                          ordered: [
                            { key: "mfrID" },
                            { value: "{{ currentRow.ManufacturerID }}" },
                          ],
                        },
                        { ordered: [{ key: "_embed" }, { value: "true" }] },
                      ],
                    },
                  ],
                },
              },
            ],
          }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="fba5d"
        alignment="left"
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        hidden="true"
        key="Country"
        label="Country"
        placeholder="Select option"
        position="center"
        size={65.109375}
        valueOverride="{{ _.startCase(item) }}"
      />
      <Column
        id="dfd2e"
        alignment="left"
        editableOptions={{ showStepper: true }}
        format="string"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        key="ParentManufacturerID"
        label="Parent"
        placeholder="Enter value"
        position="center"
        size={141.515625}
        summaryAggregationMode="none"
        valueOverride={
          '{{ item == null ? "" : query_manufacturers.data.Name[query_manufacturers.data.ManufacturerID.indexOf(item)] }}'
        }
      />
      <Column
        id="97556"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="Title"
        label="Title"
        placeholder="Enter value"
        position="center"
        size={251.53125}
        summaryAggregationMode="none"
      />
      <Column
        id="49759"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="X3YBrandCode"
        label="X3Y BrandCode"
        placeholder="Enter value"
        position="center"
        size={145.5}
        summaryAggregationMode="none"
      />
      <Column
        id="77aee"
        alignment="center"
        editableOptions={{ showStepper: true }}
        format="boolean"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        key="ShowManufacturer"
        label="Show"
        placeholder="Enter value"
        position="center"
        size={68.890625}
      />
      <Column
        id="1aa96"
        alignment="left"
        editableOptions={{ showStepper: true }}
        format="boolean"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="AvailableToDealers"
        label="Available to dealers"
        placeholder="Enter value"
        position="center"
        size={133.828125}
      />
      <Column
        id="c7e72"
        alignment="center"
        editableOptions={{ showStepper: true }}
        format="boolean"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        key="DisplayOnMainPage"
        label="Display on Main Page"
        placeholder="Enter value"
        position="center"
        size={147.515625}
        summaryAggregationMode="none"
      />
      <Column
        id="92a27"
        alignment="center"
        editableOptions={{ showStepper: true }}
        format="boolean"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        key="NewFlag"
        label="New"
        placeholder="Enter value"
        position="center"
        size={64.75}
      />
      <Column
        id="077bd"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="WarrantyTerms"
        label="Warranty"
        placeholder="Enter value"
        position="center"
        size={176.171875}
      />
      <Column
        id="5ad5f"
        alignment="center"
        format="boolean"
        groupAggregationMode="none"
        key="Keywords"
        label="Keywords"
        placeholder="Enter value"
        position="center"
        size={75.390625}
      />
      <Column
        id="3fbdb"
        alignment="left"
        cellTooltipMode="overflow"
        format="multilineString"
        groupAggregationMode="none"
        hidden="true"
        key="HomePageHTML"
        label="html"
        placeholder="Enter value"
        position="center"
        size={1415}
      />
      <Column
        id="ac991"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="ManufacturerURL"
        label="URL"
        placeholder="Enter value"
        position="center"
        size={192.203125}
        summaryAggregationMode="none"
      />
      <Column
        id="5886e"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="MetaDescriptionTag"
        label="Meta description tag"
        placeholder="Enter value"
        position="center"
        size={1054.953125}
      />
      <Column
        id="431f4"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="PageHeader"
        label="Page header"
        placeholder="Enter value"
        position="center"
        size={95.109375}
        summaryAggregationMode="none"
      />
      <Column
        id="abce8"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="SEOText1"
        label="Seo text 1"
        placeholder="Enter value"
        position="center"
        size={1399.46875}
      />
      <Column
        id="840b9"
        alignment="center"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="false"
        key="ShowRank"
        label="Sort"
        placeholder="Enter value"
        position="center"
        size={41.140625}
      />
      <Column
        id="cf862"
        alignment="left"
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        hidden="true"
        key="LastChangeUser"
        label="Last change user"
        placeholder="Select option"
        position="center"
        size={120.125}
        valueOverride="{{ _.startCase(item) }}"
      />
      <Column
        id="7c05b"
        alignment="left"
        format="datetime"
        groupAggregationMode="none"
        hidden="true"
        key="LastChangeDate"
        label="Last change date"
        placeholder="Enter value"
        position="center"
        size={162.15625}
      />
      <Column
        id="f40c5"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="ShortBrandName"
        label="Short brand name"
        placeholder="Enter value"
        position="center"
        size={127.796875}
      />
      <Column
        id="ba963"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        key="HtmlLen"
        label="HTML cnt"
        placeholder="Enter value"
        position="center"
        size={74.59375}
        summaryAggregationMode="none"
      />
      <Column
        id="66959"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="Banner"
        label="Banner"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="f32e3"
        alignment="center"
        format="boolean"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        key="SEONoIndex"
        label="SEO no index"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
        valueOverride={'{{ _.startCase(item) == "TRUE" }}'}
      />
      <Column
        id="9e567"
        alignment="center"
        format="boolean"
        groupAggregationMode="none"
        key="AutoOverride"
        label="Auto override"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="2caa1"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="agdURL"
        label="Agd url"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <ToolbarButton
        id="1a"
        icon="bold/interface-text-formatting-filter-2"
        label="Filter"
        type="filter"
      />
      <ToolbarButton
        id="3c"
        icon="bold/interface-download-button-2"
        label="Download"
        type="custom"
      >
        <Event
          id="63044516"
          event="clickToolbar"
          method="run"
          params={{
            ordered: [
              {
                src: "utils.exportData(ManufacturerList.data, 'filename', 'csv');",
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </ToolbarButton>
      <ToolbarButton
        id="4d"
        icon="bold/interface-arrows-round-left"
        label="Refresh"
        type="custom"
      >
        <Event
          id="4b2a31e3"
          event="clickToolbar"
          method="trigger"
          params={{ ordered: [] }}
          pluginId="query_manufacturers"
          type="datasource"
          waitMs="0"
          waitType="debounce"
        />
      </ToolbarButton>
    </Table>
  </View>
</Container>
