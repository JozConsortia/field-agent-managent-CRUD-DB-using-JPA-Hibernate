package za.az.model.entities;

import java.util.Date;
import javax.annotation.Generated;
import javax.persistence.metamodel.SingularAttribute;
import javax.persistence.metamodel.StaticMetamodel;

@Generated(value="EclipseLink-2.7.10.v20211216-rNA", date="2026-04-17T22:57:12")
@StaticMetamodel(AgentEntity.class)
public class AgentEntity_ { 

    public static volatile SingularAttribute<AgentEntity, String> gender;
    public static volatile SingularAttribute<AgentEntity, String> maritialStatus;
    public static volatile SingularAttribute<AgentEntity, String> name;
    public static volatile SingularAttribute<AgentEntity, Date> dateOfBirth;
    public static volatile SingularAttribute<AgentEntity, Long> id;
    public static volatile SingularAttribute<AgentEntity, Date> creationDate;
    public static volatile SingularAttribute<AgentEntity, Integer> age;

}