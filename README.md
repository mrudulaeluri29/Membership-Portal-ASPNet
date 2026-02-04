# Membership Portal (ASP.NET)

A role-based ASP.NET web application that implements secure user authentication, authorization, and staff-managed workflows using a custom hashing library. 
The project emphasizes backend development fundamentals, security-aware design, and clear separation of concerns within a multi-project .NET solution.

## Project Summary

The Membership Portal is a role-based web application designed to manage user authentication and access control in a secure and structured way.

The system supports two user roles: Members and Staff. Members can register and authenticate to access member-specific functionality, while Staff users are granted elevated privileges to manage accounts and access protected administrative pages.

The application enforces authentication and authorization at the server level, ensuring that users can only access resources permitted by their assigned role. All user credentials are handled securely and are never stored in plain text. Password processing is delegated to a dedicated hashing library, keeping security logic separate from the web application and reducing the risk of accidental exposure.

## Core Functionality

- Role-based authentication for Members and Staff
- Authorization checks to restrict access to staff-only pages
- Secure password handling through a custom hashing library
- Member self-registration workflow
- Staff account management functionality
- XML-based data persistence for clarity and simplicity
- WCF service integration with a TryIt testing page


## Technology Stack

- ASP.NET Web Forms using C#
- .NET Framework
- WCF Services
- Custom hashing library
- XML for data storage
- Visual Studio

## Security Design

User passwords are never stored in plain text.  
All credentials are processed through a hashing utility before being persisted.

By isolating hashing logic inside a separate library, the application maintains a clean boundary between security concerns and application logic. This approach mirrors real-world system design and reduces the risk of accidental credential exposure.


## How the Application Works

1. Users authenticate through the login page.
2. Credentials are hashed using the hashing library.
3. User roles are validated before granting access.
4. Members are restricted to member-only functionality.
5. Staff users can access administrative and management pages.
6. Data is stored and retrieved from XML files in the App_Data directory.


## Running the Project Locally

1. Clone the repository: git clone https://github.com/mrudulaeluri29/Membership-Portal-ASPNet.git
2. Open the solution file inside the `WebApp` folder using Visual Studio.
3. Restore NuGet packages if prompted.
4. Run the application using IIS Express.

## Design Considerations

- Clear separation between application logic and security logic
- Minimal dependencies to keep the system easy to reason about
- Explicit role checks to prevent unauthorized access
- Repository structure designed for readability and maintainability


## Potential Enhancements

- Replace XML storage with a relational database
- Introduce salted and adaptive password hashing
- Add centralized logging and exception handling
- Implement unit tests for the hashing library
- Improve UI validation and user feedback

## Author

**Mrudula Eluri**

This project was developed as part of academic coursework and later refined to reflect professional software engineering practices and standards.
