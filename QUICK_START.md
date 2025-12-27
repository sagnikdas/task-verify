# Quick Start Guide

## Setup

1. **Install Flutter dependencies:**
   ```bash
   flutter pub get
   ```

2. **Run the app:**
   ```bash
   flutter run
   ```

## Testing the App

### Manager Flow

1. **Login as Manager:**
   - Select "Manager" role
   - Enter any name (e.g., "John Manager")
   - Click "Continue"

2. **View Dashboard:**
   - See list of existing tasks
   - Tasks show status, flat number, issue type, and assigned staff

3. **Create a Task:**
   - Click "Create Task" FAB
   - Fill in:
     - Flat Number (e.g., "D-401")
     - Issue Type (dropdown)
     - Priority (dropdown)
     - Assign To (select staff member)
     - Description (optional)
   - Click "Create Task"

4. **View Task Details:**
   - Tap any task card
   - See task information, timeline, proofs, and OTP (if pending)

### Staff Flow

1. **Login as Staff:**
   - Select "Staff" role
   - Enter any name (e.g., "Mike Staff")
   - Click "Continue"

2. **View Assigned Tasks:**
   - See list of tasks assigned to you
   - Tasks show status badges

3. **Start a Task:**
   - Tap a task with "Assigned" status
   - Click "Start Task"
   - Camera will open - capture a photo
   - Location will be captured automatically
   - Task status changes to "In Progress"

4. **Complete a Task:**
   - Tap a task with "In Progress" status
   - Capture 1-3 completion photos
   - Add optional comment
   - Click "Mark as Completed (OTP Pending)"
   - Note the OTP shown in the success message
   - Task status changes to "Completed (OTP Pending)"

5. **Close a Task:**
   - Tap a task with "Completed (OTP Pending)" status
   - Enter the 6-digit OTP (get it from manager or from completion message)
   - Click "Verify & Close Task"
   - Task status changes to "Closed"

## Mock Data

The app comes with pre-populated mock data:
- 3 staff members (John Electrician, Mike Plumber, Sarah Housekeeping)
- 3 sample tasks in different states

## Permissions

The app requires:
- **Camera**: For capturing task photos
- **Location**: For GPS verification

These permissions will be requested when needed.

## Notes

- All data is stored in-memory (will be lost on app restart)
- OTP is auto-generated when task is completed
- Only live camera capture is allowed (no gallery)
- GPS location is automatically captured
- All actions are timestamped
