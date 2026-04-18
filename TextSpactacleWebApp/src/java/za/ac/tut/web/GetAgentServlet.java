/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package za.ac.tut.web;

import java.io.IOException;
import java.io.PrintWriter;
import javax.ejb.EJB;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import za.ac.ejb.bl.AgentEntityFacadeLocal;

/**
 *
 * @author mmako
 */
public class GetAgentServlet extends HttpServlet {

    @EJB AgentEntityFacadeLocal afl;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Integer count = afl.count();
        
        request.setAttribute("count", count);
        
        request.getRequestDispatcher("count_agent_outcome.jsp").forward(request, response);
    }
}
