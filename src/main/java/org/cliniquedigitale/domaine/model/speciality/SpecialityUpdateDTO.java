package org.cliniquedigitale.domaine.model.speciality;

public class SpecialityUpdateDTO {
    private Long id;
    private String code;
    private String name;
    private String description;
    private Long departmentId;

    public SpecialityUpdateDTO() {}

    public SpecialityUpdateDTO(Long id, String code, String name, String description, Long departmentId) {
        this.id = id;
        this.code = code;
        this.name = name;
        this.description = description;
        this.departmentId = departmentId;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getCode() {
        return code;
    }

    public void setCode(String code) {
        this.code = code;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Long getDepartmentId() {
        return departmentId;
    }

    public void setDepartmentId(Long departmentId) {
        this.departmentId = departmentId;
    }
}
