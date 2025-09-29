package net.bigpoint.cityrama.controller.field
{
   import com.greensock.TweenMax;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsGlobalVariables;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.BoulderFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IEventDrop;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ShowBoulderFloaterAndRemoveCommand extends SimpleCommand implements ICommand
   {
      private var _boulder:BoulderFieldObject;
      
      public function ShowBoulderFloaterAndRemoveCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc4_:ConfigPhaseDTO = null;
         var _loc2_:EventProxy = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
         var _loc3_:* = 0;
         if(!(_loc6_ && Boolean(this)))
         {
            this._boulder = param1.getBody() as BoulderFieldObject;
            if(!_loc6_)
            {
               §§push(this._boulder);
               if(_loc5_)
               {
                  §§pop().billboardObjectVo.userInteractionLocked = true;
                  if(_loc5_)
                  {
                  }
                  addr107:
                  §§push(this._boulder);
                  if(_loc5_ || Boolean(param1))
                  {
                  }
                  addr146:
                  §§push(§§pop().boulderObjectVo);
                  if(!(_loc6_ && Boolean(param1)))
                  {
                     addr163:
                     if(§§pop() is IEventDrop)
                     {
                        if(_loc5_ || Boolean(_loc3_))
                        {
                           addr173:
                           §§push(this._boulder.boulderObjectVo);
                        }
                     }
                  }
                  §§pop().currentEventLocaleId = _loc2_.currentRunningEventQuestLocaleId;
               }
               addr116:
               §§push(§§pop().boulderObjectVo);
               if(!(_loc6_ && Boolean(_loc2_)))
               {
                  addr124:
                  §§push(§§pop().isEventBoulder);
                  if(_loc5_ || Boolean(_loc2_))
                  {
                     §§push(§§pop());
                     if(_loc5_)
                     {
                        addr136:
                        if(§§pop())
                        {
                           if(_loc6_)
                           {
                           }
                        }
                        §§goto(addr163);
                     }
                  }
                  addr139:
                  §§pop();
                  if(!_loc6_)
                  {
                     addr142:
                     §§push(this._boulder);
                     if(_loc5_)
                     {
                        §§goto(addr146);
                     }
                     §§goto(addr173);
                  }
               }
               §§goto(addr163);
            }
            addr177:
            _loc4_ = new ConfigPhaseDTO({});
            _loc4_.listEntryOutputs = this._boulder.boulderObjectVo.informationFloaterPhase.listEntryOutputs;
            if(!(_loc6_ && Boolean(this)))
            {
               §§push(OptionsGlobalVariables.getInstance());
               if(_loc5_)
               {
                  §§push(§§pop().showDropIcons);
                  if(_loc5_)
                  {
                     if(§§pop())
                     {
                        if(!_loc6_)
                        {
                           facade.sendNotification(ApplicationNotificationConstants.EVALUATE_DROPS,{
                              "tO":this._boulder,
                              "cP":_loc4_
                           });
                           if(_loc6_)
                           {
                           }
                           §§goto(addr238);
                        }
                     }
                     §§push(OptionsGlobalVariables.getInstance());
                     if(!(_loc6_ && Boolean(param1)))
                     {
                        §§push(§§pop().showFloater);
                        if(!(_loc6_ && Boolean(this)))
                        {
                           if(§§pop())
                           {
                              if(_loc5_)
                              {
                              }
                              §§goto(addr238);
                           }
                           §§goto(addr243);
                        }
                        §§goto(addr253);
                     }
                  }
                  §§goto(addr271);
               }
               §§push(§§pop().showDropIcons);
               if(_loc5_ || Boolean(this))
               {
                  §§goto(addr270);
               }
               addr271:
               if(§§pop())
               {
                  if(!(_loc6_ && Boolean(this)))
                  {
                     §§push(_loc4_.listEntryOutputs.length);
                     if(_loc5_)
                     {
                        _loc3_ = §§pop();
                        if(_loc6_)
                        {
                        }
                     }
                     §§goto(addr321);
                  }
                  §§push(_loc3_);
                  if(_loc5_ || Boolean(_loc3_))
                  {
                     if(§§pop() == 1)
                     {
                        if(_loc5_ || Boolean(_loc3_))
                        {
                        }
                     }
                  }
                  addr321:
                  _loc3_ = §§pop();
                  if(_loc6_)
                  {
                  }
                  §§goto(addr238);
               }
               TweenMax.delayedCall(_loc3_,this.removeBoulder);
               §§goto(addr238);
            }
            §§push(0.5);
            if(_loc6_ && Boolean(this))
            {
            }
            §§goto(addr321);
         }
         §§push(this._boulder);
         if(!(_loc6_ && Boolean(_loc2_)))
         {
            §§push(§§pop().boulderObjectVo);
            if(_loc5_)
            {
               §§push(§§pop().informationFloaterPhase == null);
               if(_loc5_ || Boolean(this))
               {
                  §§push(!§§pop());
                  if(_loc6_)
                  {
                  }
                  §§goto(addr139);
               }
               §§push(§§pop());
               if(!_loc6_)
               {
                  if(§§pop())
                  {
                     if(_loc5_)
                     {
                        §§pop();
                        if(_loc5_)
                        {
                           §§push(this._boulder);
                           if(_loc5_)
                           {
                              §§push(§§pop().boulderObjectVo);
                              if(_loc5_)
                              {
                              }
                              §§goto(addr124);
                           }
                        }
                        §§goto(addr142);
                     }
                     §§goto(addr163);
                  }
                  §§goto(addr99);
               }
               §§goto(addr136);
            }
            §§push(§§pop().informationFloaterPhase.listEntryOutputs.length > 0);
            if(_loc5_)
            {
               addr99:
               if(§§pop())
               {
                  if(!(_loc6_ && Boolean(param1)))
                  {
                     §§goto(addr107);
                  }
                  §§goto(addr177);
               }
               addr238:
               this._boulder.invalidateInformationFloaterManager();
               if(_loc5_)
               {
                  addr243:
                  §§push(OptionsGlobalVariables.getInstance());
                  if(_loc5_)
                  {
                     §§push(§§pop().showFloater);
                     if(_loc5_)
                     {
                        addr270:
                        §§push(§§pop());
                        if(!_loc6_)
                        {
                           addr253:
                           if(!§§pop())
                           {
                              if(_loc5_)
                              {
                                 §§pop();
                                 if(_loc5_)
                                 {
                                    §§push(OptionsGlobalVariables.getInstance());
                                 }
                              }
                           }
                        }
                        §§push(§§pop());
                     }
                  }
               }
               return;
            }
            §§goto(addr124);
         }
         §§goto(addr116);
      }
      
      private function removeBoulder() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         if(!_loc3_)
         {
            _loc1_.removeGameObjectVofromMatrix(this._boulder.boulderObjectVo);
            if(!(_loc3_ && Boolean(this)))
            {
               sendNotification(ApplicationNotificationConstants.PLAYFIELD_REMOVE_ITEM,this._boulder);
            }
         }
      }
   }
}

