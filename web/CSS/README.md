# CSS Files - Minimalistic Design

This folder contains CSS files for each page in the application with a clean, modern, minimalistic design.

## Files Created:
- `login.css` - Login page styling
- `register.css` - Registration page styling
- `dashboard.css` - Dashboard page styling
- `addTask.css` - Add task page styling
- `analytics.css` - Analytics page styling

## How to Use:

Add the following line in the `<head>` section of each JSP page:

### For login.jsp:
```html
<link rel="stylesheet" href="<%=request.getContextPath()%>/CSS/login.css">
```

### For register.jsp:
```html
<link rel="stylesheet" href="<%=request.getContextPath()%>/CSS/register.css">
```

### For dashboard.jsp:
```html
<link rel="stylesheet" href="<%=request.getContextPath()%>/CSS/dashboard.css">
```

### For addTask.jsp:
```html
<link rel="stylesheet" href="<%=request.getContextPath()%>/CSS/addTask.css">
```

### For analytics.jsp:
```html
<link rel="stylesheet" href="<%=request.getContextPath()%>/CSS/analytics.css">
```

## Design Features:
- Clean, modern minimalistic design
- Consistent color scheme (purple gradient: #667eea to #764ba2)
- Smooth transitions and hover effects
- Responsive layout
- Card-based UI components
- Proper spacing and typography
- Accessible form elements

## Color Palette:
- Primary: #667eea (Purple)
- Primary Hover: #5568d3
- Success: #10b981 (Green)
- Danger: #ef4444 (Red)
- Background: #f5f7fa (Light Gray)
- Text: #333 (Dark Gray)
- Secondary Text: #555, #666, #999

## Additional CSS Classes:
You may need to wrap some elements in divs with specific classes for proper styling. See the examples below.
