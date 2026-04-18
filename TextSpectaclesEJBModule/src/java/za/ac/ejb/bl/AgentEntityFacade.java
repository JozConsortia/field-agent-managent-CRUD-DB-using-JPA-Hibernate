/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package za.ac.ejb.bl;

import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import za.az.model.entities.AgentEntity;

/**
 *
 * @author mmako
 */
@Stateless
public class AgentEntityFacade extends AbstractFacade<AgentEntity> implements AgentEntityFacadeLocal {

    @PersistenceContext(unitName = "TextSpectaclesEJBModulePU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public AgentEntityFacade() {
        super(AgentEntity.class);
    }
    
}
