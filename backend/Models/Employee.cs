using System.ComponentModel.DataAnnotations;
namespace EmployeeManagement.Models;

public class Employee
{
    public int Id { get; set; }

    [Required(ErrorMessage = "First Name is required")]
    public string FirstName { get; set; } = default!;

    [Required(ErrorMessage = "Last Name is required")]
    public string LastName { get; set; } = default!;

    [Required(ErrorMessage = "Email is required")]
    [EmailAddress(ErrorMessage = "Invaid Email Address")]
    public string Email { get; set; } = default!;

    [Required(ErrorMessage = "Phone is required")]
    public string Phone { get; set; } = default!;
    
     [Required(ErrorMessage ="Position is required")]
    public string Position { get; set; } = default!;
}
