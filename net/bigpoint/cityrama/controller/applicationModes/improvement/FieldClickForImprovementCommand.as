package net.bigpoint.cityrama.controller.applicationModes.improvement
{
   import com.greensock.TweenMax;
   import com.greensock.data.TweenMaxVars;
   import com.greensock.easing.Expo;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.field.PlayfieldInteractiveProxy;
   import net.bigpoint.cityrama.model.field.interfaces.IImprovable;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.improvement.ImprovementCursorProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigImprovementDTO;
   import net.bigpoint.cityrama.view.cursor.AttachImprovementToCursorCommand;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class FieldClickForImprovementCommand extends SimpleCommand
   {
      private var _playfieldInteractiveProxy:PlayfieldInteractiveProxy;
      
      private var _improvementCursorProxy:ImprovementCursorProxy;
      
      public function FieldClickForImprovementCommand()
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
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc2_:IImprovable = null;
         var _loc3_:* = NaN;
         var _loc4_:* = NaN;
         var _loc5_:BillboardObject = null;
         var _loc6_:GameConfigProxy = null;
         var _loc7_:* = null;
         var _loc8_:TweenMaxVars = null;
         var _loc9_:Number = NaN;
         if(_loc11_)
         {
            this._playfieldInteractiveProxy = PlayfieldInteractiveProxy(facade.retrieveProxy(PlayfieldInteractiveProxy.NAME));
            if(_loc11_)
            {
            }
            addr339:
            _loc2_ = (this._playfieldInteractiveProxy.clickObject as BillboardObject).billboardObjectVo as IImprovable;
            addr333:
            addr336:
            addr335:
            if(!_loc10_)
            {
               this._improvementCursorProxy = facade.retrieveProxy(ImprovementCursorProxy.NAME) as ImprovementCursorProxy;
               if(!(_loc10_ && Boolean(this)))
               {
                  §§push(this._improvementCursorProxy.currentSelectedImprovementCid);
                  if(_loc11_)
                  {
                     §§push(§§pop());
                     if(!_loc10_)
                     {
                        _loc3_ = §§pop();
                        if(_loc10_ && Boolean(_loc3_))
                        {
                        }
                        §§goto(addr596);
                     }
                  }
                  addr398:
                  _loc4_ = §§pop();
                  if(_loc10_ && Boolean(_loc3_))
                  {
                  }
                  §§goto(addr416);
               }
               §§goto(addr407);
            }
            §§push(this._playfieldInteractiveProxy);
            if(!_loc10_)
            {
               §§push(§§pop().clickObject);
               if(_loc11_ || Boolean(param1))
               {
                  §§push((§§pop() as BillboardObject).billboardObjectVo.buildingDTO.id);
                  if(!_loc10_)
                  {
                     §§push(§§pop());
                     if(!_loc10_)
                     {
                        §§goto(addr398);
                     }
                  }
                  addr407:
                  if(_loc3_ != -1)
                  {
                     if(!(_loc10_ && Boolean(param1)))
                     {
                        addr416:
                        if(_loc2_.numFreeImprovementSlots > 0)
                        {
                           if(!(_loc10_ && Boolean(param1)))
                           {
                              addr430:
                              _loc5_ = this._playfieldInteractiveProxy.clickObject as BillboardObject;
                              _loc6_ = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
                              addr429:
                              if(_loc11_)
                              {
                                 §§push(ConfigImprovementDTO(_loc6_.config.improvements[_loc3_]).quality);
                                 if(_loc11_ || Boolean(_loc2_))
                                 {
                                    §§push(§§pop());
                                 }
                                 _loc7_ = §§pop();
                              }
                              _loc8_ = new TweenMaxVars();
                              _loc8_.glowFilter(20,20,AttachImprovementToCursorCommand.getColorByQuality(_loc7_),1);
                              if(_loc11_ || Boolean(this))
                              {
                                 _loc8_.ease(Expo.easeInOut);
                                 if(_loc11_ || Boolean(param1))
                                 {
                                    _loc8_.repeat(1);
                                    if(_loc11_ || Boolean(param1))
                                    {
                                       _loc8_.yoyo(true);
                                       if(_loc11_)
                                       {
                                          _loc5_.container.filters = [];
                                          if(_loc11_ || Boolean(_loc3_))
                                          {
                                          }
                                          addr523:
                                          TweenMax.to(_loc5_.container,1,_loc8_);
                                          if(_loc11_)
                                          {
                                          }
                                          addr540:
                                          sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_EQUIP_PLAYFIELDITEM_IMPROVEMENT,{
                                             "bid":_loc4_,
                                             "imp":_loc3_,
                                             "slot":_loc9_
                                          });
                                          if(_loc10_ && Boolean(this))
                                          {
                                          }
                                          addr576:
                                          (this._playfieldInteractiveProxy.clickObject as BillboardObject).invalidateIconStateManager();
                                       }
                                       addr582:
                                    }
                                    sendNotification(ApplicationNotificationConstants.DETACH_IMPROVEMENT_FROM_CURSOR);
                                    if(_loc11_ || Boolean(param1))
                                    {
                                       §§goto(addr576);
                                    }
                                    §§goto(addr582);
                                 }
                                 TweenMax.killTweensOf(_loc5_.container);
                                 if(_loc11_)
                                 {
                                    §§goto(addr523);
                                 }
                              }
                              _loc9_ = _loc2_.freeImprovementSlots[0].id;
                              if(_loc11_)
                              {
                                 §§goto(addr540);
                              }
                              §§goto(addr523);
                           }
                           addr590:
                        }
                        else
                        {
                           sendNotification(ApplicationNotificationConstants.OPEN_HIP_POPUP,_loc4_);
                           if(!_loc10_)
                           {
                              §§goto(addr590);
                           }
                        }
                        §§goto(addr596);
                     }
                  }
                  else
                  {
                     sendNotification(ApplicationNotificationConstants.OPEN_HIP_POPUP,_loc4_);
                  }
                  §§goto(addr596);
               }
               §§goto(addr430);
            }
            §§goto(addr429);
         }
         §§push(this._playfieldInteractiveProxy);
         if(!(_loc10_ && Boolean(_loc3_)))
         {
            §§push(§§pop().clickObject);
            if(_loc11_)
            {
               §§push(§§pop() == null);
               if(_loc11_ || Boolean(_loc2_))
               {
                  §§push(!§§pop());
                  if(_loc11_)
                  {
                     §§push(§§pop());
                     if(_loc11_)
                     {
                        if(§§pop())
                        {
                           if(!_loc10_)
                           {
                              §§pop();
                              if(_loc11_)
                              {
                                 §§push(this._playfieldInteractiveProxy);
                                 if(!(_loc10_ && Boolean(param1)))
                                 {
                                    §§push(§§pop().clickObject);
                                    if(!(_loc10_ && Boolean(_loc2_)))
                                    {
                                       §§push(§§pop() as BillboardObject == null);
                                       if(_loc11_)
                                       {
                                       }
                                    }
                                    addr318:
                                    §§push((§§pop() as BillboardObject).billboardObjectVo);
                                    if(_loc11_)
                                    {
                                       §§goto(addr332);
                                    }
                                    §§goto(addr339);
                                 }
                                 addr134:
                                 §§push(§§pop().clickObject);
                                 if(_loc11_)
                                 {
                                    §§push((§§pop() as BillboardObject).billboardObjectVo);
                                    if(_loc11_)
                                    {
                                       §§push(§§pop() is IImprovable);
                                       if(!(_loc10_ && Boolean(param1)))
                                       {
                                          addr151:
                                          §§push(§§pop());
                                          if(_loc10_ && Boolean(this))
                                          {
                                          }
                                          §§goto(addr283);
                                       }
                                       addr279:
                                       §§push(§§pop());
                                       if(!_loc10_)
                                       {
                                          addr282:
                                          addr283:
                                          if(§§pop())
                                          {
                                             if(!(_loc10_ && Boolean(_loc3_)))
                                             {
                                                addr298:
                                                §§pop();
                                                if(!(_loc10_ && Boolean(this)))
                                                {
                                                   §§push(this._playfieldInteractiveProxy);
                                                   if(_loc11_ || Boolean(_loc2_))
                                                   {
                                                      addr315:
                                                      §§push(§§pop().clickObject);
                                                      if(_loc11_)
                                                      {
                                                      }
                                                      §§goto(addr336);
                                                   }
                                                   §§goto(addr335);
                                                }
                                                §§goto(addr339);
                                             }
                                          }
                                          addr332:
                                          §§push(§§pop().isExpansionObject);
                                          if(_loc11_ || Boolean(_loc3_))
                                          {
                                             addr331:
                                             §§push(!§§pop());
                                          }
                                          if(§§pop())
                                          {
                                             §§goto(addr333);
                                          }
                                          addr596:
                                          return;
                                          §§push(§§pop());
                                       }
                                       §§goto(addr298);
                                    }
                                    addr229:
                                    §§push(§§pop().hasEmergency());
                                    if(!_loc10_)
                                    {
                                       §§push(!§§pop());
                                       if(_loc11_ || Boolean(_loc3_))
                                       {
                                          addr240:
                                          §§push(§§pop());
                                          if(!_loc10_)
                                          {
                                             addr243:
                                             if(§§pop())
                                             {
                                                if(_loc11_ || Boolean(param1))
                                                {
                                                }
                                             }
                                             §§goto(addr282);
                                          }
                                          §§goto(addr283);
                                       }
                                       §§goto(addr332);
                                    }
                                 }
                                 §§goto(addr318);
                              }
                              addr175:
                              §§push(this._playfieldInteractiveProxy);
                              if(_loc11_)
                              {
                                 §§push(§§pop().clickObject);
                                 if(_loc11_)
                                 {
                                    §§push((§§pop() as BillboardObject).billboardObjectVo);
                                    if(!_loc10_)
                                    {
                                       §§push(§§pop().isUnderConstruction());
                                       if(!_loc10_)
                                       {
                                          addr190:
                                          §§push(!§§pop());
                                          if(_loc11_)
                                          {
                                             addr193:
                                             §§push(§§pop());
                                             if(_loc11_)
                                             {
                                                if(§§pop())
                                                {
                                                   if(_loc10_ && Boolean(this))
                                                   {
                                                   }
                                                   §§goto(addr298);
                                                }
                                                §§goto(addr240);
                                             }
                                             §§goto(addr283);
                                          }
                                          §§pop();
                                          if(!_loc10_)
                                          {
                                             §§push(this._playfieldInteractiveProxy);
                                             if(_loc10_ && Boolean(_loc2_))
                                             {
                                             }
                                          }
                                          §§goto(addr339);
                                       }
                                    }
                                    addr271:
                                    §§push(§§pop().isConnectedToStreet);
                                    if(_loc11_ || Boolean(this))
                                    {
                                       §§goto(addr279);
                                    }
                                    §§goto(addr298);
                                 }
                                 §§goto(addr318);
                              }
                              §§goto(addr315);
                           }
                        }
                        addr106:
                        §§push(§§pop());
                        if(!_loc10_)
                        {
                           if(§§pop())
                           {
                              if(!(_loc10_ && Boolean(_loc2_)))
                              {
                                 §§pop();
                                 if(_loc11_ || Boolean(this))
                                 {
                                    §§push(this._playfieldInteractiveProxy);
                                    if(!(_loc10_ && Boolean(_loc2_)))
                                    {
                                       §§goto(addr134);
                                    }
                                    addr258:
                                    §§push(§§pop().clickObject);
                                    if(_loc10_)
                                    {
                                    }
                                    §§goto(addr318);
                                 }
                                 §§goto(addr175);
                              }
                              §§goto(addr331);
                           }
                           §§goto(addr151);
                        }
                        §§goto(addr243);
                     }
                     if(§§pop())
                     {
                        if(!(_loc10_ && Boolean(_loc3_)))
                        {
                           §§pop();
                           if(!(_loc10_ && Boolean(param1)))
                           {
                              §§goto(addr175);
                           }
                           addr254:
                           §§push(this._playfieldInteractiveProxy);
                           if(!_loc10_)
                           {
                              §§goto(addr258);
                           }
                           §§goto(addr339);
                        }
                        §§goto(addr190);
                     }
                     §§goto(addr193);
                  }
                  §§push(!§§pop());
                  if(_loc11_)
                  {
                     §§goto(addr106);
                  }
                  §§goto(addr331);
               }
               §§pop();
               if(_loc11_)
               {
                  §§goto(addr254);
               }
               §§goto(addr339);
            }
            addr261:
            §§push((§§pop() as BillboardObject).billboardObjectVo);
            if(_loc11_ || Boolean(this))
            {
               §§goto(addr271);
            }
            §§goto(addr339);
         }
         §§push(§§pop().clickObject);
         if(_loc11_ || Boolean(param1))
         {
            §§push((§§pop() as BillboardObject).billboardObjectVo);
            if(!_loc10_)
            {
               §§goto(addr229);
            }
            §§goto(addr332);
         }
         §§goto(addr261);
      }
   }
}

