<Container
  id="container14"
  _direction="vertical"
  _gap="12px"
  _type="stack"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  hoistFetching={true}
  loading=""
  padding="12px"
  showBody={true}
  showBorder={false}
>
  <Header>
    <Text
      id="containerTitle14"
      value="#### New Service"
      verticalAlign="center"
    />
  </Header>
  <View id="e3b44" viewKey="View 1">
    <TextInput
      id="nameInput"
      formDataKey="Name"
      label="Name"
      labelWidth="150"
      labelWidthUnit="px"
      maxLength="30"
      placeholder="Enter value"
      required={true}
      value={'{{ manufacturer.value != null ? manufacturer.value.Name : ""}}'}
    />
    <Container
      id="container28"
      footerPadding="4px 12px"
      headerPadding="0"
      hidden="{{ manufacturerID.value == null }}"
      margin="0"
      padding="12px"
      showBody={true}
      showHeader={true}
      style={{ ordered: [{ background: "canvas" }] }}
    >
      <Header>
        <Button
          id="button43"
          heightType="auto"
          style={{ ordered: [] }}
          styleVariant="outline"
          text="Add"
        >
          <Event
            id="12a2d70f"
            event="click"
            method="run"
            params={{
              ordered: [
                {
                  src: "currentCategoryPage.setValue(null);\nmodalCategoryPage.show();\n",
                },
              ],
            }}
            pluginId=""
            type="script"
            waitMs="0"
            waitType="debounce"
          />
        </Button>
        <Text
          id="containerTitle61"
          heightType="fixed"
          value="**Category Pages**"
          verticalAlign="center"
        />
      </Header>
      <View id="aadab" viewKey="View 1">
        <Table
          id="table19"
          autoColumnWidth={true}
          cellSelection="none"
          clearChangesetOnSave={true}
          data="{{ query_category_pages.data }}"
          defaultSelectedRow={{
            mode: "index",
            indexType: "display",
            index: "",
          }}
          defaultSort={[{ object: { columnId: "c2cd8", direction: "asc" } }]}
          dynamicColumnProperties={{ formatByIndex: "auto" }}
          emptyMessage="No rows found"
          enableSaveActions={true}
          groupByColumns={{}}
          groupedColumnConfig={{ expandByDefault: true }}
          heightType="auto"
          margin="0"
          overflowType="pagination"
          primaryKeyColumnId="33cae"
          rowBackgroundColor=""
          rowHeight="small"
          rowSelection="none"
          showBorder={true}
          showFooter={true}
          showHeader={true}
          templatePageSize="20"
          toolbarPosition="bottom"
        >
          <Column
            id="d17ce"
            alignment="right"
            editableOptions={{ showStepper: true }}
            format="decimal"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            hidden="true"
            key="ManufacturerID"
            label="Manufacturer id"
            placeholder="Enter value"
            position="center"
            size={114.09375}
            summaryAggregationMode="none"
          />
          <Column
            id="33cae"
            alignment="right"
            editable="false"
            editableOptions={{ showStepper: true }}
            format="decimal"
            formatOptions={{ showSeparators: false, notation: "standard" }}
            groupAggregationMode="sum"
            hidden="false"
            key="CategoryID"
            label="Cat. ID"
            placeholder="Enter value"
            position="center"
            size={56.4375}
            summaryAggregationMode="none"
          />
          <Column
            id="d9a14"
            alignment="left"
            format="link"
            formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
            groupAggregationMode="none"
            key="CategoryName"
            label="Category "
            placeholder="Enter value"
            position="center"
            referenceId="Category"
            size={71.578125}
            summaryAggregationMode="none"
          >
            <Event
              id="f345ca5b"
              event="clickCell"
              method="run"
              params={{
                ordered: [
                  {
                    src: "currentCategoryPage.setValue(currentSourceRow);\n//currentGroupID.setValue(currentSourceRow.GroupID);\nmodalCategoryPage.show();",
                  },
                ],
              }}
              pluginId=""
              type="script"
              waitMs="0"
              waitType="debounce"
            />
          </Column>
          <Column
            id="b65b9"
            alignment="right"
            editableOptions={{ showStepper: true }}
            format="decimal"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            hidden="true"
            key="SortOrder"
            label="Sort order"
            placeholder="Enter value"
            position="center"
            size={77.21875}
            summaryAggregationMode="none"
          />
          <Column
            id="f74b1"
            alignment="left"
            format="string"
            groupAggregationMode="none"
            key="PageName"
            label="Page Name"
            placeholder="Enter value"
            position="center"
            size={87.53125}
            summaryAggregationMode="none"
          />
          <Column
            id="401e6"
            alignment="left"
            format="string"
            groupAggregationMode="none"
            key="CanonicalURL"
            label="Canonical URL"
            placeholder="Enter value"
            position="center"
            size={105.0625}
            summaryAggregationMode="none"
          />
          <Column
            id="483b6"
            alignment="left"
            format="string"
            groupAggregationMode="none"
            key="MetaTitle"
            label="Meta Title"
            placeholder="Enter value"
            position="center"
            size={76.078125}
            summaryAggregationMode="none"
          />
          <Column
            id="e3a39"
            alignment="center"
            cellTooltip="{{ item }}"
            cellTooltipMode="custom"
            format="icon"
            formatOptions={{
              icon: '{{ item == null || item == "" ? "" : "/icon:bold/interface-text-formatting-left-align" }}',
            }}
            groupAggregationMode="none"
            key="SEOFriendlyText"
            label="Seo Friendly Text"
            placeholder="Enter value"
            position="center"
            size={119.484375}
            summaryAggregationMode="none"
          />
          <Column
            id="01933"
            alignment="center"
            cellTooltip="{{ item }}"
            cellTooltipMode="custom"
            format="icon"
            formatOptions={{
              icon: '{{ item == null || item == "" ? "" : "/icon:bold/interface-text-formatting-left-align" }}',
            }}
            groupAggregationMode="none"
            key="MetaDescription"
            label="Meta Description"
            placeholder="Enter value"
            position="center"
            size={120.765625}
            summaryAggregationMode="none"
          />
          <Column
            id="c3110"
            alignment="center"
            format="boolean"
            formatOptions={{ automaticColors: true }}
            groupAggregationMode="none"
            key="ShowCategoryLink"
            label="Show Category Llink"
            placeholder="Enter value"
            position="center"
            size={141.296875}
            summaryAggregationMode="none"
            valueOverride={'{{ _.startCase(item) == "TRUE"}}'}
          />
          <Column
            id="6d5e5"
            alignment="left"
            editableOptions={{ showStepper: true }}
            format="link"
            formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
            groupAggregationMode="sum"
            placeholder="Enter value"
            position="center"
            referenceId="remove"
            size={16}
            summaryAggregationMode="none"
            valueOverride="remove"
          >
            <Event
              id="faac19e8"
              event="clickCell"
              method="run"
              params={{
                ordered: [
                  {
                    src: 'query_category_attributes_delete.trigger({\n  additionalScope: {\n    mfrID: manufacturerID.value,\n    categoryID: currentSourceRow.CategoryID\n  },\n  onSuccess: function (data) {\n    query_category_pages.trigger();\n  },\n  onFailure: function (error) {\n    console.log(error);\n    //success = false;\n    utils.showNotification({title: "Item Delete", description: "Item " + currentRow.Category + " has failed to delete.", notificationType: "error", duration: 10 });\n  }\n});\n',
                  },
                ],
              }}
              pluginId=""
              type="script"
              waitMs={0}
              waitType="debounce"
            />
          </Column>
        </Table>
      </View>
    </Container>
    <Container
      id="groupLogo"
      _gap="0px"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      hidden="true"
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
      style={{ ordered: [{ background: "rgba(255, 255, 255, 0)" }] }}
    >
      <View id="84d2c" viewKey="View 1">
        <Image
          id="image2"
          horizontalAlign="center"
          src={
            '{{(urlparams.href.startsWith("https://admin-uat.pyrworkshop.com") ? "https://uat.pyrworkshop.com/images/manufacturers/" : "https://pyramydair.com/images/manufacturers/") +  (manufacturerID.value == null || logoFileInput.value == "" ? "none.png" : logoFileInput.value)}}'
          }
        />
        <TextInput
          id="logoFileInput"
          formDataKey="LogoFile"
          label="Logo Image"
          labelWidth="150"
          labelWidthUnit="px"
          patternType="url"
          placeholder="image.png"
          value={
            '{{ manufacturer.value != null ? manufacturer.value.LogoFile : "" }}'
          }
        />
      </View>
    </Container>
    <Container
      id="stack3"
      _gap="40px"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      padding="0"
      showBody={true}
      showBorder={false}
    >
      <View id="30ca6" viewKey="View 1">
        <Include src="./containerSmallImage.rsx" />
        <Include src="./containerLargeImage.rsx" />
      </View>
    </Container>
    <Container
      id="group1"
      _direction="vertical"
      _gap="16px"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
      style={{ ordered: [{ background: "rgba(255, 255, 255, 0)" }] }}
    >
      <View id="84d2c" viewKey="View 1">
        <TextInput
          id="shortBrandNameInput"
          formDataKey="ShortBrandName"
          label="Short Brand Name"
          labelWidth="150"
          labelWidthUnit="px"
          maxLength="20"
          placeholder="Enter value"
          required={true}
          value={
            '{{ manufacturer.value != null ? manufacturer.value.ShortBrandName : ""}}'
          }
        />
        <TextInput
          id="X3YBrandCodeInput"
          formDataKey="X3YBrandCode"
          label="X3Y Brand Code"
          labelWidth="150"
          labelWidthUnit="px"
          maxLength="50"
          placeholder="Enter value"
          value={
            '{{ manufacturer.value != null ? manufacturer.value.X3YBrandCode : ""}}'
          }
        />
      </View>
    </Container>
    <TextInput
      id="countryInput"
      formDataKey="Country"
      label="Country"
      labelWidth="150"
      labelWidthUnit="px"
      maxLength="20"
      placeholder="Enter value"
      value={
        '{{ manufacturer.value != null ? manufacturer.value.Country : ""}}'
      }
    />
    <Container
      id="container25"
      _direction="vertical"
      _gap="8px"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
    >
      <View id="7816d" viewKey="View 1">
        <Checkbox
          id="showManufacturerInput"
          formDataKey="ShowManufacturer"
          label="Show Brand/Mfr"
          labelPosition="left"
          labelWidth="150"
          labelWidthUnit="px"
          value="{{ manufacturer.value != null ? manufacturer.value.ShowManufacturer : false }}"
        />
        <Checkbox
          id="availableToDealersInput"
          formDataKey="AvailableToDealers"
          label="Available to Dealers"
          labelPosition="left"
          labelWidth="150"
          labelWidthUnit="px"
          value="{{ manufacturer.value != null ? manufacturer.value.AvailableToDealers : false }}"
        />
        <Checkbox
          id="newFlagInput"
          formDataKey="NewFlag"
          label="New"
          labelPosition="left"
          labelWidth="150"
          labelWidthUnit="px"
          value="{{ manufacturer.value != null ? manufacturer.value.NewFlag : false }}"
        />
        <Checkbox
          id="displayOnMainPageInput"
          formDataKey="DisplayOnMainPage"
          label="Display on Main Page"
          labelPosition="left"
          labelWidth="150"
          labelWidthUnit="px"
          value="{{ manufacturer.value != null ? manufacturer.value.DisplayOnMainPage : false }}"
        />
      </View>
    </Container>
    <NumberInput
      id="showRankInput"
      allowNull={true}
      currency="USD"
      formDataKey="ShowRank"
      inputValue={0}
      label="Show Rank"
      labelWidth="150"
      labelWidthUnit="px"
      min="1"
      placeholder="0"
      showClear={true}
      showSeparators={true}
      showStepper={true}
      value="{{ manufacturer.value != null ? manufacturer.value.ShowRank : null}}"
    />
    <Select
      id="parentManufacturerIDInput"
      allowCustomValue={true}
      allowDeselect={true}
      clearInputValueOnChange={true}
      data="{{ query_manufacturers.data }}"
      emptyMessage="No options"
      fallbackTextByIndex=""
      formDataKey="ParentManufacturerID"
      hidden="{{manufacturerID.value == null}}"
      hiddenByIndex=""
      iconByIndex={
        '{{ item.ShowManufacturer == 1 ? "" : "/icon:bold/interface-edit-view-off" }}'
      }
      label="Parent Brand/Mfr"
      labels={'{{ item.Name /* + " - " item.ManufacturerID*/ }}'}
      labelWidth="150"
      labelWidthUnit="px"
      overlayMaxHeight={375}
      placeholder="Select an option"
      searchMode="disabled"
      showClear={true}
      showSelectionIndicator={true}
      value={
        '{{ manufacturer.value != null ? manufacturer.value.ParentManufacturerID : ""}}'
      }
      values="{{ item.ManufacturerID }}"
    />
    <TextInput
      id="warrantyTermsInput"
      formDataKey="WarrantyTerms"
      label="Warranty Terms"
      labelWidth="150"
      labelWidthUnit="px"
      maxLength="30"
      placeholder="Enter value"
      value={
        '{{ manufacturer.value != null ? manufacturer.value.WarrantyTerms : ""}}'
      }
    />
    <TextInput
      id="titleInput"
      formDataKey="Title"
      label="META Title"
      labelWidth="150"
      labelWidthUnit="px"
      maxLength="255"
      placeholder="Enter value"
      value={'{{ manufacturer.value != null ? manufacturer.value.Title : ""}}'}
    />
    <TextInput
      id="pageHeaderInput"
      formDataKey="PageHeader"
      hidden="true"
      label="Page header"
      labelWidth="150"
      labelWidthUnit="px"
      maxLength="255"
      placeholder="Enter value"
      value={
        '{{ manufacturer.value != null ? manufacturer.value.PageHeader : ""}}'
      }
    />
    <TextInput
      id="keywordsInput"
      formDataKey="Keywords"
      hidden="true"
      label="Keywords"
      labelWidth="150"
      labelWidthUnit="px"
      maxLength="255"
      placeholder="Enter value"
      value={
        '{{ manufacturer.value != null ? manufacturer.value.Keywords : ""}}'
      }
    />
    <Container
      id="group2"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      hidden="true"
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
      style={{ ordered: [{ background: "rgba(255, 255, 255, 0)" }] }}
    >
      <View id="21af8" viewKey="View 1">
        <Text
          id="homePageHTMLLabel2"
          style={{ ordered: [] }}
          value="**Home Page HTML**"
          verticalAlign="center"
        />
        <TextEditor id="homePageHTMLInput2" formDataKey="" value="'<p></p>'" />
      </View>
    </Container>
    <TextInput
      id="metaDescriptionTagInput"
      formDataKey="MetaDescriptionTag"
      hidden="{{manufacturerID.value == null}}"
      label="META Description"
      labelWidth="150"
      labelWidthUnit="px"
      maxLength="255"
      placeholder="Enter value"
      value={
        '{{ manufacturer.value != null ? manufacturer.value.MetaDescriptionTag : ""}}'
      }
    />
    <Container
      id="tabbedContainerDescription"
      currentViewKey="{{ self.viewKeys[2] }}"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      overflowType="hidden"
      padding="12px"
      showBody={true}
      showHeader={true}
      style={{ ordered: [{ background: "canvas" }] }}
    >
      <Header>
        <Tabs
          id="tabs3"
          itemMode="static"
          navigateContainer={true}
          style={{
            ordered: [
              { selectedText: "primary" },
              { fontSize: "labelEmphasizedFont" },
              { fontWeight: "labelEmphasizedFont" },
              { fontFamily: "labelEmphasizedFont" },
            ],
          }}
          targetContainerId="tabbedContainerDescription"
          value="{{ self.values[0] }}"
        >
          <Option id="dccf2" value="Tab 1" />
          <Option id="18c50" value="Tab 2" />
          <Option id="90063" value="Tab 3" />
        </Tabs>
      </Header>
      <View id="19e29" viewKey="SEO Text Top">
        <TextEditor
          id="homePageHTMLInput"
          events={[
            {
              ordered: [
                { event: "change" },
                { type: "widget" },
                { method: "setValue" },
                { pluginId: "textHomePageHTMLClean" },
                { targetId: null },
                {
                  params: {
                    ordered: [
                      {
                        value:
                          '{{ self.value != "<p><br></p>" ? self.value : "" }}',
                      },
                    ],
                  },
                },
                { waitType: "debounce" },
                { waitMs: "0" },
                { id: "45d1a6ba" },
              ],
            },
          ]}
          margin="0"
          value={
            '{{ manufacturer.value != null ? manufacturer.value.HomePageHTML : "" }}'
          }
        />
      </View>
      <View id="e5330" viewKey="HTML Source">
        <TextArea
          id="textHomePageHTMLClean"
          autoResize={true}
          hideLabel={true}
          label="Description"
          labelPosition="top"
          margin="0"
          maxLines="20"
          minLines=""
          placeholder="Enter value"
          showCharacterCount={true}
          value={
            '{{ manufacturer.value != null ? manufacturer.value.HomePageHTML : "" }}'
          }
        >
          <Event
            id="e98b40ed"
            event="blur"
            method="setValue"
            params={{ ordered: [{ value: "{{ self.value }}" }] }}
            pluginId="homePageHTMLInput"
            type="widget"
            waitMs="0"
            waitType="debounce"
          />
        </TextArea>
      </View>
      <View
        id="a45e6"
        disabled={false}
        hidden={false}
        iconPosition="left"
        viewKey="SEO Text Top Preview"
      >
        <Text
          id="text43"
          style={{ ordered: [] }}
          value="{{ textHomePageHTMLClean.value }}"
        />
      </View>
    </Container>
    <TextInput
      id="SEOText1Input"
      formDataKey="SEOText1"
      hidden="true"
      label="SEO text"
      labelWidth="150"
      labelWidthUnit="px"
      maxLength="255"
      placeholder="Enter value"
      value={
        '{{ manufacturer.value != null ? manufacturer.value.SEOText1 : ""}}'
      }
    />
    <Container
      id="tabbedContainerSEOText"
      currentViewKey="{{ self.viewKeys[2] }}"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      overflowType="hidden"
      padding="12px"
      showBody={true}
      showHeader={true}
      style={{ ordered: [{ background: "canvas" }] }}
    >
      <Header>
        <Tabs
          id="tabs4"
          itemMode="static"
          navigateContainer={true}
          style={{
            ordered: [
              { selectedText: "primary" },
              { fontSize: "labelEmphasizedFont" },
              { fontWeight: "labelEmphasizedFont" },
              { fontFamily: "labelEmphasizedFont" },
            ],
          }}
          targetContainerId="tabbedContainerSEOText"
          value="{{ self.values[0] }}"
        >
          <Option id="dccf2" value="Tab 1" />
          <Option id="18c50" value="Tab 2" />
          <Option id="90063" value="Tab 3" />
        </Tabs>
      </Header>
      <View id="19e29" viewKey="SEO Text Middle">
        <TextEditor
          id="seoTextHTMLInput"
          events={[
            {
              ordered: [
                { event: "change" },
                { type: "widget" },
                { method: "setValue" },
                { pluginId: "textSEOTextHTMLClean" },
                { targetId: null },
                {
                  params: {
                    ordered: [
                      {
                        value:
                          '{{ self.value != "<p><br></p>" ? self.value : "" }}',
                      },
                    ],
                  },
                },
                { waitType: "debounce" },
                { waitMs: "0" },
                { id: "747a9263" },
              ],
            },
          ]}
          margin="0"
          value={
            '{{ manufacturer.value != null ? manufacturer.value.SEOText1 : ""}}'
          }
        />
      </View>
      <View id="e5330" viewKey="HTML Source">
        <TextArea
          id="textSEOTextHTMLClean"
          autoResize={true}
          hideLabel={true}
          label="Description"
          labelPosition="top"
          margin="0"
          maxLines="20"
          minLines=""
          placeholder="Enter value"
          showCharacterCount={true}
          value={
            '{{ manufacturer.value != null ? manufacturer.value.SEOText1 : ""}}'
          }
        >
          <Event
            id="b43b6ea6"
            event="blur"
            method="setValue"
            params={{ ordered: [{ value: "{{ self.value }}" }] }}
            pluginId="seoTextHTMLInput"
            type="widget"
            waitMs="0"
            waitType="debounce"
          />
        </TextArea>
      </View>
      <View
        id="a45e6"
        disabled={false}
        hidden={false}
        iconPosition="left"
        viewKey="SEO Text Middle Preview"
      >
        <Text
          id="text46"
          style={{ ordered: [] }}
          value="{{ textSEOTextHTMLClean.value }}"
        />
      </View>
    </Container>
    <Checkbox
      id="seoNoIndex"
      formDataKey=""
      label="SEO No Index"
      labelPosition="left"
      labelWidth="150"
      labelWidthUnit="px"
      value={
        '{{ manufacturer.value != null ? manufacturer.value.SEONoIndex == "TRUE"\n : false }}'
      }
    />
    <Checkbox
      id="autoOverride"
      formDataKey=""
      label="Auto Override"
      labelPosition="left"
      labelWidth="150"
      labelWidthUnit="px"
      value="{{ manufacturer.value != null ? manufacturer.value.AutoOverride : false }}"
    />
    <TextInput
      id="manufacturerURLInput"
      formDataKey="ManufacturerURL"
      hidden="{{manufacturerID.value == null}}"
      label="Manufacturer URL"
      labelWidth="150"
      labelWidthUnit="px"
      maxLength="255"
      placeholder="Enter value"
      value={
        '{{ manufacturer.value != null ? manufacturer.value.ManufacturerURL : ""}}'
      }
    />
    <TextInput
      id="agdURLInput"
      formDataKey="ManufacturerURL"
      hidden="{{manufacturerID.value == null}}"
      label="AGD URL"
      labelWidth="150"
      labelWidthUnit="px"
      maxLength="255"
      placeholder="Enter value"
      value={'{{ manufacturer.value != null ? manufacturer.value.agdURL : ""}}'}
    />
  </View>
</Container>
