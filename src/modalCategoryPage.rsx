<ModalFrame
  id="modalCategoryPage"
  footerPadding="8px 12px"
  headerPadding="8px 12px"
  hidden={true}
  hideOnEscape={true}
  isHiddenOnMobile={true}
  overlayInteraction={true}
  padding="8px 12px"
  showFooter={true}
  showHeader={true}
  showOverlay={true}
  size="medium"
>
  <Header>
    <Text id="modalTitle1" value="### Category Page" verticalAlign="center" />
    <Button
      id="modalCloseButton1"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="aac2df13"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalCategoryPage"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <Select
      id="selectCategory"
      data="{{ query_categories.data }}"
      emptyMessage="No options"
      label="Category"
      labels="{{ item.CategoryName }}"
      labelWidth="150"
      labelWidthUnit="px"
      overlayMaxHeight={375}
      placeholder="Select an option"
      required={true}
      showSelectionIndicator={true}
      value="{{ currentCategoryPage.value != null ? currentCategoryPage.value.CategoryID : null }}"
      values="{{ item.CategoryID }}"
    />
    <TextInput
      id="textCanonicalURL"
      label="Canonical URL"
      labelWidth="150"
      labelWidthUnit="px"
      placeholder="Relative URL"
      value="{{ currentCategoryPage.value != null ? currentCategoryPage.value.CanonicalURL : null }}"
    />
    <TextInput
      id="textPageName"
      label="Page Name"
      labelWidth="150"
      labelWidthUnit="px"
      placeholder="Enter value"
      value="{{ currentCategoryPage.value != null ? currentCategoryPage.value.PageName : null }}"
    />
    <TextInput
      id="textMetaTitle"
      label="Meta Title"
      labelWidth="150"
      labelWidthUnit="px"
      placeholder="Enter value"
      value="{{ currentCategoryPage.value != null ? currentCategoryPage.value.MetaTitle : null }}"
    />
    <TextInput
      id="textMetaDescription"
      label="Meta Description"
      labelWidth="150"
      labelWidthUnit="px"
      placeholder="Enter value"
      value="{{ currentCategoryPage.value != null ? currentCategoryPage.value.MetaDescription : null}}"
    />
    <TextArea
      id="seoFriendlyText"
      autoResize={true}
      label="SEO Friendly Text"
      labelWidth="150"
      labelWidthUnit="px"
      minLines={2}
      placeholder="Enter value"
      value="{{ currentCategoryPage.value != null ? currentCategoryPage.value.SEOFriendlyText : null}}"
    />
    <SegmentedControl
      id="isShowCategoryLink"
      data=""
      deprecatedLabels={[]}
      disabled="false"
      disabledByIndex=""
      formDataKey=""
      iconByIndex=""
      iconPositionByIndex=""
      itemMode="static"
      label="Show Category Link"
      labels=""
      labelWidth="150"
      labelWidthUnit="px"
      marginType="normal"
      paddingType="spacious"
      style={{
        ordered: [
          { background: "surfacePrimary" },
          { border: "rgb(127, 37, 37)" },
          { indicatorBackground: "rgb(127, 37, 37)" },
          { labels: "rgb(0, 0, 0)" },
        ],
      }}
      value={
        '{{ currentCategoryPage.value != null && currentCategoryPage.value.ShowCategoryLink != null ? currentCategoryPage.value.ShowCategoryLink : "FALSE" }}'
      }
      values=""
    >
      <Option
        id="0c798"
        disabled={false}
        iconPosition="left"
        label="Yes"
        value="TRUE"
      />
      <Option
        id="28aa9"
        disabled={false}
        iconPosition="left"
        label="No"
        value="FALSE"
      />
    </SegmentedControl>
  </Body>
  <Footer>
    <Button
      id="buttonSaveRelatedItems"
      disabled="{{ selectCategory.value == null }}"
      text="Save"
    >
      <Event
        id="9c5428c7"
        enabled=""
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: "query_category_attributes_addupdate.trigger({\n  onSuccess: function (data) {\n    query_category_pages.trigger();\n    modalCategoryPage.hide();\n  }\n});",
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button42"
      style={{ ordered: [] }}
      styleVariant="outline"
      text="Cancel"
    >
      <Event
        id="f7cc0e4b"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalCategoryPage"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
</ModalFrame>
