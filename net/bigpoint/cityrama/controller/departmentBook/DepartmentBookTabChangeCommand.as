package net.bigpoint.cityrama.controller.departmentBook
{
   import net.bigpoint.cityrama.model.departmentBook.DepartmentTabProxy;
   import net.bigpoint.cityrama.view.departmentBook.EmergencyDepartmentDeactivationTabMediator;
   import net.bigpoint.cityrama.view.departmentBook.EmergencyDepartmentDetailTabMediator;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.EmergencyDepartmentBook;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class DepartmentBookTabChangeCommand extends SimpleCommand
   {
      public function DepartmentBookTabChangeCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc4_:EmergencyDepartmentBook = null;
         var _loc5_:EmergencyDepartmentDetailTabMediator = null;
         var _loc6_:EmergencyDepartmentDeactivationTabMediator = null;
         var _loc2_:Object = param1.getBody();
         var _loc3_:DepartmentTabProxy = facade.retrieveProxy(DepartmentTabProxy.NAME) as DepartmentTabProxy;
         if(!(_loc8_ && Boolean(_loc3_)))
         {
            if(!_loc2_.container)
            {
            }
            §§goto(addr241);
         }
         _loc4_ = _loc2_.container as EmergencyDepartmentBook;
         _loc5_ = facade.retrieveMediator(EmergencyDepartmentDetailTabMediator.NAME) as EmergencyDepartmentDetailTabMediator;
         _loc6_ = facade.retrieveMediator(EmergencyDepartmentDeactivationTabMediator.NAME) as EmergencyDepartmentDeactivationTabMediator;
         if(!(_loc8_ && Boolean(_loc3_)))
         {
            if(!_loc4_)
            {
            }
            §§goto(addr241);
         }
         §§push(_loc3_.selectedIndex);
         if(_loc9_)
         {
            var _loc7_:* = §§pop();
            if(!_loc8_)
            {
               §§push(DepartmentTabProxy.DEPARTMENT_INDEX);
               if(_loc9_ || Boolean(_loc2_))
               {
                  §§push(_loc7_);
                  if(!(_loc8_ && Boolean(_loc2_)))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!(_loc8_ && Boolean(this)))
                        {
                           §§push(0);
                           if(!_loc9_)
                           {
                              addr234:
                           }
                        }
                     }
                     else
                     {
                        §§push(DepartmentTabProxy.DEACTIVATE_INDEX);
                        if(_loc9_ || Boolean(param1))
                        {
                           §§push(_loc7_);
                        }
                     }
                     addr239:
                  }
                  if(§§pop() !== §§pop())
                  {
                     §§push(2);
                  }
               }
               §§goto(addr239);
            }
            §§push(1);
            if(_loc9_ || Boolean(_loc2_))
            {
               §§goto(addr234);
            }
            §§goto(addr239);
         }
         switch(§§pop())
         {
            case 0:
               facade.removeMediator(EmergencyDepartmentDeactivationTabMediator.NAME);
               if(!_loc8_)
               {
                  this.handleSideMenu(_loc4_,true);
                  if(_loc9_ || Boolean(_loc2_))
                  {
                     if(!_loc5_)
                     {
                        if(!_loc9_)
                        {
                           addr151:
                           if(!_loc6_)
                           {
                              if(!_loc8_)
                              {
                                 _loc6_ = new EmergencyDepartmentDeactivationTabMediator(_loc4_);
                                 if(_loc9_)
                                 {
                                    facade.registerMediator(_loc6_);
                                 }
                              }
                           }
                           _loc6_.init();
                           if(_loc9_)
                           {
                           }
                           break;
                        }
                        addr169:
                        break;
                     }
                     addr109:
                     if(_loc2_.cat)
                     {
                        if(_loc9_)
                        {
                           _loc5_.init(_loc2_.cat);
                           if(_loc8_ && Boolean(_loc3_))
                           {
                              §§goto(addr169);
                           }
                        }
                     }
                  }
                  break;
               }
               _loc5_ = new EmergencyDepartmentDetailTabMediator(_loc4_);
               if(_loc9_)
               {
                  facade.registerMediator(_loc5_);
               }
               §§goto(addr109);
            case 1:
               facade.removeMediator(EmergencyDepartmentDetailTabMediator.NAME);
               if(!_loc8_)
               {
                  this.handleSideMenu(_loc4_,false);
                  if(!(_loc8_ && Boolean(param1)))
                  {
                     §§goto(addr151);
                  }
                  break;
               }
               §§goto(addr169);
         }
         addr241:
      }
      
      private function handleSideMenu(param1:EmergencyDepartmentBook, param2:Boolean = false) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            §§push(param1.sideMenuComponent);
            if(!(_loc4_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(_loc3_)
                  {
                     §§push(param1.sideMenuComponent);
                     if(_loc3_ || param2)
                     {
                        §§push(param2);
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§pop().visible = §§pop();
                           if(_loc3_)
                           {
                           }
                        }
                        addr64:
                        §§pop().includeInLayout = §§pop();
                     }
                  }
               }
               return;
            }
            addr63:
            §§goto(addr64);
            §§push(param2);
         }
         §§goto(addr63);
         §§push(param1.sideMenuComponent);
      }
   }
}

