/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package za.ac.tut.web;

import java.io.IOException;
import java.io.PrintWriter;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import za.ac.ejb.bl.AgentEntityFacadeLocal;
import za.az.model.entities.AgentEntity;

/**
 *
 * @author mmako
 */
public class AddAgentServlet extends HttpServlet {

    @EJB AgentEntityFacadeLocal afl; 
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Long id = Long.parseLong(request.getParameter("id"));
        String name = request.getParameter("name");
        Integer age = Integer.parseInt(request.getParameter("age"));
        String gender = request.getParameter("gender");
        String dob = request.getParameter("dob");
        String maritalStatus = request.getParameter("maritalStatus");
        
        AgentEntity agent = new AgentEntity();
        try {
            agent = createAgent(id, name, age, gender, dob, maritalStatus);
        } catch (ParseException ex) {
            Logger.getLogger(AddAgentServlet.class.getName()).log(Level.SEVERE, null, ex);
        }
        afl.create(agent);
        
        request.setAttribute("id", id);
        request.setAttribute("name", name);
        
        RequestDispatcher disp = request.getRequestDispatcher("add_outcome.jsp");
        disp.forward(request, response);
    }

    private AgentEntity createAgent(Long id, String name, Integer age, String gender, String dob, String maritalStatus) throws ParseException {
        AgentEntity agent = new AgentEntity();
        
        agent.setId(id);
        agent.setName(name);
        agent.setAge(age);
        agent.setGender(gender);
        
        SimpleDateFormat format = new SimpleDateFormat("yyyy-mm-dd");
        Date dateOFBirth = format.parse(dob);
        agent.setDateOfBirth(dateOFBirth);
        agent.setMaritialStatus(maritalStatus);
        agent.setCreationDate(new Date());
        
        return agent;
    }

}
