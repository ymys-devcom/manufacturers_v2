CALL frGetManufacturerCategoryAttributes({{ ManufacturerID }})

/*SELECT 
    ManufacturerID, 
    m.CategoryID,
    -- c.Name as CategoryName,
    -- SortOrder,
    MAX(CASE WHEN m.Name = 'ShowCategoryLink' THEN Value END) AS ShowCategoryLink,
    MAX(CASE WHEN m.Name = 'PageName' THEN Value END) AS PageName,
    MAX(CASE WHEN m.Name = 'CanonicalURL' THEN Value END) AS CanonicalURL,
    MAX(CASE WHEN m.Name = 'MetaTitle' THEN Value END) AS MetaTitle,
    MAX(CASE WHEN m.Name = 'SEOFriendlyText' THEN Value END) AS SEOFriendlyText,
    MAX(CASE WHEN m.Name = 'MetaDescription' THEN Value END) AS MetaDescription
FROM 
    ManufacturerAttributes m
-- JOIN 
--    Categories c ON m.CategoryID = c.CategoryID
WHERE 
    m.CategoryID > 0 
    AND ManufacturerID = {{ ManufacturerID }}
GROUP BY 
    ManufacturerID, 
    m.CategoryID
    -- c.Name,
    -- SortOrder;
HAVING 
    MAX(CASE WHEN m.Name = 'ShowCategoryLink' THEN Value END) is not null 
    OR MAX(CASE WHEN m.Name = 'PageName' THEN Value END) is not null 
    OR MAX(CASE WHEN m.Name = 'CanonicalURL' THEN Value END) is not null 
    OR MAX(CASE WHEN m.Name = 'MetaTitle' THEN Value END) is not null 
    OR MAX(CASE WHEN m.Name = 'SEOFriendlyText' THEN Value END) is not null 
    OR MAX(CASE WHEN m.Name = 'MetaDescription' THEN Value END) is not null   
  */