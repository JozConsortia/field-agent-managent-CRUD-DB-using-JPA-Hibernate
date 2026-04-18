/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package za.ac.tut.web;

import java.io.IOException;
import java.io.PrintWriter;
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
public class EditAgentServlet extends HttpServlet {

    @EJB AgentEntityFacadeLocal afl;
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Long id = Long.parseLong(request.getParameter("id"));
        Integer age = Integer.parseInt(request.getParameter("age"));
        
        AgentEntity agent = afl.find(id);
        agent.setAge(age);
        afl.edit(agent);
        
        request.setAttribute("id", id);
        
        RequestDispatcher disp = request.getRequestDispatcher("edit_agent_outcome.jsp");
        disp.forward(request, response);
    }
}
