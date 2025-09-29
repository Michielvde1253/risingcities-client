package net.bigpoint.cityrama.controller.infrastructure.heatmap
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.baseView.BasementViewProxy;
   import net.bigpoint.cityrama.view.field.SecurityGradeHeatMapMediator;
   import net.bigpoint.cityrama.view.mainMenu.OptionsMenuMediator;
   import net.bigpoint.cityrama.view.mainMenu.ViewModeMenuMediator;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ChangeHeatmapViewStateCommand extends SimpleCommand implements ICommand
   {
      private var _heatMapMediator:SecurityGradeHeatMapMediator;
      
      private var _viewModeMediator:ViewModeMenuMediator;
      
      private var _optionsMediator:OptionsMenuMediator;
      
      private var _basementProxy:BasementViewProxy;
      
      public function ChangeHeatmapViewStateCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         §§push(param1.getName());
         if(!_loc5_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(!_loc5_)
         {
            this._heatMapMediator = facade.retrieveMediator(SecurityGradeHeatMapMediator.NAME) as SecurityGradeHeatMapMediator;
            if(_loc5_)
            {
            }
            addr41:
            this._optionsMediator = facade.retrieveMediator(OptionsMenuMediator.NAME) as OptionsMenuMediator;
            if(!_loc5_)
            {
               this._basementProxy = facade.retrieveProxy(BasementViewProxy.NAME) as BasementViewProxy;
            }
            var _loc3_:* = _loc2_;
            if(_loc4_ || _loc3_)
            {
               §§push(ApplicationNotificationConstants.HIDE_HEATMAP);
               if(_loc4_ || _loc2_)
               {
                  §§push(_loc3_);
                  if(_loc4_ || Boolean(param1))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc4_)
                        {
                           §§push(0);
                           if(_loc5_ && Boolean(param1))
                           {
                           }
                        }
                     }
                     else
                     {
                        §§push(ApplicationNotificationConstants.SHOW_BLINDSPOT_HEATMAP);
                        if(_loc4_ || _loc2_)
                        {
                        }
                        addr177:
                        §§push(_loc3_);
                     }
                     §§goto(addr187);
                  }
                  addr178:
                  if(§§pop() === §§pop())
                  {
                     addr179:
                     §§push(2);
                     if(!_loc5_)
                     {
                        addr182:
                     }
                  }
                  else
                  {
                     §§push(3);
                  }
                  §§goto(addr187);
               }
               §§push(_loc3_);
               if(!(_loc5_ && Boolean(this)))
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc4_ || Boolean(this))
                     {
                     }
                     §§goto(addr187);
                  }
                  else
                  {
                     §§goto(addr177);
                     §§push(ApplicationNotificationConstants.SHOW_DEPARTMENT_HEATMAP);
                  }
                  §§goto(addr179);
               }
               §§goto(addr178);
            }
            §§push(1);
            if(!_loc4_)
            {
               §§goto(addr182);
            }
            addr187:
            switch(§§pop())
            {
               case 0:
                  this.hideHeatMap();
                  if(!_loc5_)
                  {
                     break;
                  }
                  addr76:
                  break;
               case 1:
                  this.showBlindSpotHeatMap();
                  if(!(_loc5_ && Boolean(param1)))
                  {
                     §§goto(addr76);
                  }
                  break;
               case 2:
                  this.showHeatMap(param1.getBody() as String);
                  if(!(_loc5_ && _loc3_))
                  {
                     break;
                  }
            }
            return;
            addr59:
         }
         this._viewModeMediator = facade.retrieveMediator(ViewModeMenuMediator.NAME) as ViewModeMenuMediator;
         if(!_loc5_)
         {
            §§goto(addr41);
         }
         §§goto(addr59);
      }
      
      private function showHeatMap(param1:String) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            this._heatMapMediator.showHeatMap(param1);
         }
         var _loc2_:* = param1;
         if(_loc3_ || Boolean(_loc2_))
         {
            §§push(ServerTagConstants.FIRE_DEPARTMENT);
            if(!(_loc4_ && Boolean(param1)))
            {
               §§push(_loc2_);
               if(!(_loc4_ && Boolean(this)))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc3_)
                     {
                        addr184:
                        §§push(1);
                        if(!(_loc3_ || Boolean(this)))
                        {
                           addr200:
                        }
                     }
                     addr192:
                  }
                  else
                  {
                     §§push(ServerTagConstants.POLICE_DEPARTMENT);
                     if(!(_loc4_ && _loc3_))
                     {
                        §§push(_loc2_);
                        if(_loc3_)
                        {
                        }
                        addr196:
                        if(§§pop() === §§pop())
                        {
                           addr197:
                           §§push(2);
                           if(_loc3_)
                           {
                              §§goto(addr200);
                           }
                        }
                        else
                        {
                           §§push(3);
                        }
                     }
                  }
                  §§goto(addr205);
               }
               if(§§pop() === §§pop())
               {
                  if(!_loc4_)
                  {
                     §§goto(addr184);
                  }
                  §§goto(addr205);
               }
               else
               {
                  §§push(ServerTagConstants.HOSPITAL);
               }
               §§goto(addr197);
            }
            §§goto(addr196);
            §§push(_loc2_);
         }
         §§push(0);
         if(_loc4_)
         {
            §§goto(addr192);
         }
         addr205:
         switch(§§pop())
         {
            case 0:
               addr108:
               §§push(this._viewModeMediator);
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  §§push(§§pop().component);
                  if(!(_loc4_ && _loc3_))
                  {
                     §§pop().fireViewButton.selected = true;
                     if(_loc3_)
                     {
                        §§push(this._optionsMediator);
                        if(!_loc4_)
                        {
                           §§push(§§pop().component);
                           if(_loc3_)
                           {
                              §§pop().subMenueBasement.selected = true;
                              if(!_loc4_)
                              {
                                 break;
                              }
                           }
                           else
                           {
                              addr86:
                              §§pop().subMenueBasement.selected = true;
                              if(!(_loc4_ && Boolean(param1)))
                              {
                                 break;
                              }
                           }
                           addr126:
                           break;
                        }
                        addr121:
                        §§pop().component.subMenueBasement.selected = true;
                        addr120:
                        if(_loc3_)
                        {
                           §§goto(addr126);
                        }
                     }
                     break;
                  }
                  addr118:
                  §§goto(addr120);
                  §§push(this._optionsMediator);
               }
               else
               {
                  addr107:
                  §§push(§§pop().component);
               }
               §§pop().hospitalViewButton.selected = true;
               if(_loc3_ || Boolean(param1))
               {
                  §§goto(addr118);
               }
               break;
            case 1:
               §§push(this._viewModeMediator);
               if(!_loc4_)
               {
                  §§push(§§pop().component);
                  if(_loc3_)
                  {
                     §§pop().policeViewButton.selected = true;
                     if(_loc3_ || Boolean(_loc2_))
                     {
                        §§push(this._optionsMediator);
                        if(!(_loc4_ && Boolean(param1)))
                        {
                           §§push(§§pop().component);
                           if(_loc3_)
                           {
                              §§goto(addr86);
                           }
                        }
                        §§goto(addr121);
                     }
                     §§goto(addr126);
                  }
                  §§goto(addr121);
               }
               else
               {
                  §§goto(addr107);
               }
            case 2:
               §§goto(addr107);
               §§push(this._viewModeMediator);
         }
      }
      
      private function showBlindSpotHeatMap() : void
      {
      }
      
      private function hideHeatMap() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._heatMapMediator);
            if(_loc2_)
            {
               addr33:
               if(§§pop())
               {
                  if(_loc2_ || Boolean(this))
                  {
                     §§push(this._heatMapMediator);
                  }
               }
               §§push(this._viewModeMediator);
               if(!_loc1_)
               {
                  §§push(§§pop().component);
                  if(_loc2_ || Boolean(this))
                  {
                     §§pop().policeViewButton.selected = false;
                     if(!(_loc1_ && _loc2_))
                     {
                        §§push(this._viewModeMediator);
                        if(_loc2_ || _loc2_)
                        {
                        }
                        addr89:
                        §§pop().component.hospitalViewButton.selected = false;
                        if(!_loc1_)
                        {
                           this._optionsMediator.component.subMenueBasement.selected = this._basementProxy.isBaseViewEnabled;
                        }
                     }
                     §§goto(addr102);
                  }
                  §§goto(addr81);
               }
               §§push(§§pop().component);
               if(!_loc1_)
               {
                  addr81:
                  §§pop().fireViewButton.selected = false;
                  if(_loc1_)
                  {
                  }
                  §§goto(addr102);
               }
               §§goto(addr89);
            }
            §§pop().hide();
            if(_loc2_)
            {
               §§goto(addr33);
            }
            addr102:
            return;
         }
         §§goto(addr89);
         §§push(this._viewModeMediator);
      }
   }
}

