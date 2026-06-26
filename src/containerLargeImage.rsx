<Container
  id="containerLargeImage"
  _gap="0px"
  _type="stack"
  footerPadding="4px 12px"
  headerPadding="0"
  hoistFetching={true}
  margin="0"
  overflowType="hidden"
  padding="0"
  showBody={true}
  showBorder={false}
  showFooter="false"
  showHeader={true}
>
  <Header>
    <Text id="containerTitle59" value="**Banner**" verticalAlign="center" />
  </Header>
  <View id="e40c7" viewKey="View 1">
    <Image
      id="imageBanner"
      fit="contain"
      heightType="fixed"
      horizontalAlign="center"
      src={
        '{{(urlparams.href.startsWith("https://admin-uat.pyrworkshop.com") ? "https://uat.pyrworkshop.com/images/manufacturers/banner/" : "https://pyramydair.com/images/manufacturers/banner/") +  (/*manufacturerID.value == null || */tempBanner.value == null || tempBanner.value == "" ? "none.png" : tempBanner.value)}}'
      }
      style={{ ordered: [{ borderColor: "surfaceSecondaryBorder" }] }}
    >
      <Event
        id="5e3f3ff8"
        enabled="{{ tempBanner.value != null }}"
        event="click"
        method="openUrl"
        params={{
          ordered: [
            {
              url: '{{ (urlparams.href.startsWith("https://admin-uat.pyrworkshop.com") ? "https://uat.pyrworkshop.com/images/manufacturers/" : "https://pyramydair.com/images/manufacturers/") + (manufacturerID.value == null || tempBanner.value == null || tempBanner.value == "" ? "none.png" : tempBanner.value) }}',
            },
          ],
        }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Image>
    <FileDropzone
      id="fileBanner"
      _isUpgraded={true}
      accept="['jpg', 'jpeg,' 'png']"
      appendNewSelection={true}
      iconBefore="bold/programming-browser-search"
      label=""
      labelPosition="top"
      maxCount="1"
      maxSize="500kb"
      placeholder="Select or drag and drop"
    >
      <Event
        id="687f2190"
        event="parse"
        method="run"
        params={{
          ordered: [
            {
              src: 'if (fileBanner.value.length == 0 || fileBanner.invalid) {\n  tempBanner.setValue(manufacturer.value.Banner);\n} else {\n    query_image_upload_pyr.trigger({\n      additionalScope: {\n        file: fileBanner.value[0],\n        brand: 0,\n        folder: "/manufacturers/banner"\n      },\n      onSuccess: function (data) {\n        console.log(data);\n        imageBanner.setImageUrl("");\n        tempBanner.setValue(fileBanner.value[0].name);\n      },\n      onFailure: function (error) {\n        utils.showNotification({title: "Image not uploaded", notificationType: "error"});\n      }\n    });\n  //}\n}',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </FileDropzone>
  </View>
  <Footer>
    <ProgressCircle
      id="progressCircle2"
      horizontalAlign="center"
      indeterminate={true}
      value={60}
    />
    <Text
      id="text44"
      heightType="fixed"
      style={{ ordered: [{ color: "danger" }] }}
      value="**AGD images may take a few minutes to appear**"
      verticalAlign="center"
    />
  </Footer>
</Container>
