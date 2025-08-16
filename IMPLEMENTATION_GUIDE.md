# ResQlink Service Flow Implementation

## Overview
This implementation provides a complete flow from the home page to service booking, including location selection, API integration, and availability checking.

## Flow Description

### 1. Home Page → Service Selection
- User clicks on any service (Medical, Fire, Security, Towing) from the home page
- Navigates to the service screen showing available options
- Each service card (Ambulance, ResQ-Cab, ResQ-Ride, etc.) passes the service type to the next screen

### 2. Service Screen → Pickup Location
- User selects a specific service (e.g., "Ambulance")
- Service type is passed to the pickup location screen
- Screen title shows the selected service type

### 3. Pickup Location Screen Features
- **Location Search**: Users can type to search for locations with real-time suggestions
- **Current Location**: Automatic detection of user's current location
- **Location Suggestions**: Dropdown with 5 location suggestions as user types
- **API Integration**: Checks service availability using the provided API endpoint

### 4. API Integration
- **Endpoint**: `/api/Booking/available/{type}`
- **Parameters**: 
  - `type`: Service type (e.g., "Ambulance", "ResQ-Cab")
  - `lat`: Latitude of selected location
  - `lang`: Longitude of selected location
- **Response Handling**: 
  - If available: Navigate to destination screen
  - If not available: Show toast message

### 5. Flow Continuation
- Destination Screen → Service Type Screen → Payment Screen

## Implementation Details

### Dependencies Added
```yaml
geocoding: ^2.1.1
http: ^1.1.0
```

### Key Files Modified
1. `lib/features/services/services_screen.dart` - Passes service type
2. `lib/features/services/picup_location_Screen.dart` - Complete rewrite with location search and API integration
3. `lib/features/services/destination_screen.dart` - Updated to accept service type
4. `lib/features/services/service_type.dart` - Updated to show dynamic service type
5. `lib/base/constants/api_config.dart` - API configuration

### API Configuration
Update the base URL in `lib/base/constants/api_config.dart`:
```dart
static const String baseUrl = 'https://hudson-flat-here-architectural.trycloudflare.com';
```

### Features Implemented

#### Location Search
- Real-time location suggestions as user types
- Uses Google's geocoding service
- Shows formatted addresses
- Handles errors gracefully

#### Current Location
- Automatic GPS location detection
- Permission handling for location access
- Converts coordinates to readable address

#### API Integration
- Async/await pattern for smooth UX
- Timeout handling (10 seconds)
- Error handling for different HTTP status codes
- Loading states during API calls

#### User Experience
- Loading indicators during operations
- Toast messages for user feedback
- Disabled buttons during loading
- Smooth navigation flow

## Usage Instructions

1. **Update API Base URL**: Modify `lib/base/constants/api_config.dart` with your actual API domain
2. **Install Dependencies**: Run `flutter pub get` to install new dependencies
3. **Test the Flow**: 
   - Click Medical → Ambulance → Enter location → Confirm
   - The app will call the API and show availability status

## API Response Format Expected
```json
{
  "available": true/false,
  "message": "Optional message"
}
```

## Error Handling
- Network timeouts
- Invalid locations
- API errors
- Location permission denials
- Service unavailability

## Print Statements Added
The implementation includes comprehensive logging:
- Service type being checked
- Latitude and longitude values
- API response status and body
- Error messages for debugging

## Testing
To test the implementation:
1. Ensure you have a valid API endpoint
2. Test with different service types
3. Test with various locations
4. Test error scenarios (no internet, invalid API, etc.)

## Notes
- The implementation uses Google's geocoding service for location search
- Location permissions are handled automatically
- The flow is designed to be smooth and user-friendly
- All async operations show loading states
- Error messages are user-friendly and informative 