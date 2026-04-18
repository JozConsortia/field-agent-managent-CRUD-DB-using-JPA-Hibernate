/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package za.ac.ejb.bl;

import java.util.List;
import javax.ejb.Local;
import za.az.model.entities.AgentEntity;

/**
 *
 * @author mmako
 */
@Local
public interface AgentEntityFacadeLocal {

    void create(AgentEntity agentEntity);

    void edit(AgentEntity agentEntity);

    void remove(AgentEntity agentEntity);

    AgentEntity find(Object id);

    List<AgentEntity> findAll();

    List<AgentEntity> findRange(int[] range);

    int count();
    
}
