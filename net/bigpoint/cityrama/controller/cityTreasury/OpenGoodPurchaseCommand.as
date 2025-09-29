package net.bigpoint.cityrama.controller.cityTreasury
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.cityTreasury.CityTreasuryProxy;
   import net.bigpoint.cityrama.model.cityTreasury.CityTreasuryTabProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.view.cityTreasury.CityTreasuryMediator;
   import net.bigpoint.cityrama.view.cityTreasury.ui.components.CityTreasuryLayer;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenGoodPurchaseCommand extends SimpleCommand implements ICommand
   {
      public function OpenGoodPurchaseCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc14_:Boolean = true;
         var _loc15_:Boolean = false;
         var _loc7_:GameConfigProxy = null;
         var _loc8_:Number = NaN;
         var _loc9_:ConfigGoodDTO = null;
         var _loc10_:* = null;
         var _loc11_:CityTreasuryMediator = null;
         var _loc12_:PopupSettingsVo = null;
         var _loc2_:Object = param1.getBody();
         var _loc3_:CityTreasuryProxy = facade.retrieveProxy(CityTreasuryProxy.NAME) as CityTreasuryProxy;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         if(!(_loc15_ && Boolean(_loc2_)))
         {
            if(_loc2_.goodConfigId)
            {
               if(_loc15_)
               {
                  addr354:
                  addr353:
                  addr351:
                  addr350:
                  if(_loc10_ == ServerTagConstants.CLIENT_WHEEL_SPIN_TOKEN)
                  {
                     var _loc13_:* = _loc10_;
                     if(_loc14_)
                     {
                        §§push(ServerTagConstants.CLIENT_WHEEL_BUFF_TOKEN);
                        if(_loc14_ || Boolean(this))
                        {
                           §§push(_loc13_);
                           if(_loc14_ || Boolean(_loc3_))
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(!_loc15_)
                                 {
                                    §§push(0);
                                    if(_loc15_)
                                    {
                                    }
                                 }
                                 addr443:
                                 if(_loc14_ || Boolean(_loc2_))
                                 {
                                    switch(§§pop())
                                    {
                                       case 0:
                                          §§push(_loc3_.getFirstInternalPackIndexByCategoryAndContent(ServerTagConstants.CLIENT_GOOD_WHEEL_TOKEN,ServerTagConstants.CLIENT_WHEEL_BUFF_TOKEN));
                                          if(!(_loc15_ && Boolean(this)))
                                          {
                                             §§push(§§pop());
                                             if(_loc14_ || Boolean(this))
                                             {
                                                _loc5_ = §§pop();
                                                if(!_loc15_)
                                                {
                                                   addr454:
                                                   §§push(_loc3_.getCategoryIndexByTabAndCategory(CityTreasuryTabProxy.GOODS_TAB_INDEX,ServerTagConstants.CLIENT_GOOD_WHEEL_TOKEN));
                                                   if(_loc14_)
                                                   {
                                                      §§push(§§pop());
                                                      if(_loc14_)
                                                      {
                                                      }
                                                   }
                                                }
                                                break;
                                             }
                                             addr392:
                                             _loc5_ = §§pop();
                                             if(!(_loc15_ && Boolean(_loc3_)))
                                             {
                                                §§goto(addr454);
                                             }
                                             addr473:
                                             break;
                                          }
                                          addr481:
                                          §§push(§§pop());
                                          break;
                                       case 1:
                                          §§push(_loc3_.getFirstInternalPackIndexByCategoryAndContent(ServerTagConstants.CLIENT_GOOD_WHEEL_TOKEN,ServerTagConstants.CLIENT_WHEEL_SPIN_TOKEN));
                                          if(_loc14_)
                                          {
                                             §§goto(addr392);
                                             §§push(§§pop());
                                          }
                                          §§goto(addr481);
                                       default:
                                          §§goto(addr454);
                                    }
                                 }
                                 _loc4_ = §§pop();
                                 if(!(_loc15_ && Boolean(this)))
                                 {
                                    §§goto(addr473);
                                 }
                              }
                              else
                              {
                                 §§push(ServerTagConstants.CLIENT_WHEEL_SPIN_TOKEN);
                              }
                           }
                           addr434:
                           if(§§pop() !== §§pop())
                           {
                              §§push(2);
                           }
                           §§goto(addr443);
                        }
                        §§goto(addr434);
                        §§push(_loc13_);
                     }
                     §§push(1);
                     if(_loc15_)
                     {
                     }
                     §§goto(addr443);
                     addr355:
                  }
                  else
                  {
                     §§push(_loc3_.getCategoryIndexByTabAndCategory(CityTreasuryTabProxy.GOODS_TAB_INDEX,_loc10_));
                     if(_loc14_)
                     {
                        §§goto(addr481);
                     }
                  }
                  _loc4_ = §§pop();
               }
            }
            else if(_loc2_.cat)
            {
               if(_loc14_)
               {
                  §§push(_loc2_.cat);
                  if(_loc14_)
                  {
                     §§push(§§pop());
                     if(!_loc15_)
                     {
                        _loc10_ = §§pop();
                        if(!(_loc15_ && Boolean(_loc3_)))
                        {
                           §§push(ServerTagConstants.CLIENT_WHEEL_BUFF_TOKEN);
                           if(_loc14_ || Boolean(_loc2_))
                           {
                              §§push(§§pop() == §§pop());
                              if(!(_loc15_ && Boolean(_loc3_)))
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc14_ || Boolean(this))
                                    {
                                       §§pop();
                                       if(_loc15_)
                                       {
                                       }
                                       §§goto(addr355);
                                    }
                                 }
                              }
                              §§goto(addr354);
                           }
                        }
                     }
                     §§goto(addr353);
                  }
                  §§goto(addr351);
               }
               §§goto(addr350);
            }
            §§goto(addr483);
         }
         _loc7_ = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         if(_loc14_)
         {
            _loc8_ = Number(_loc2_.goodConfigId);
         }
         _loc9_ = _loc7_.goods[_loc8_];
         if(_loc9_)
         {
            if(_loc14_)
            {
               §§push(_loc9_.isTaggedGoodByTagName(ServerTagConstants.GOOD_DEXTRO));
               if(_loc14_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(!(_loc14_ || Boolean(param1)))
                     {
                        addr141:
                        §§push(_loc3_.getCategoryIndexByTabAndCategory(CityTreasuryTabProxy.GOODS_TAB_INDEX,ServerTagConstants.GOOD_KEY));
                        if(_loc14_)
                        {
                           §§push(§§pop());
                           if(_loc15_)
                           {
                              addr191:
                              _loc4_ = §§pop();
                              if(!(_loc15_ && Boolean(param1)))
                              {
                                 §§push(_loc9_.isTaggedGoodByTagName(ServerTagConstants.CLIENT_WHEEL_BUFF_TOKEN));
                                 if(_loc14_ || Boolean(this))
                                 {
                                 }
                                 addr249:
                                 if(§§pop())
                                 {
                                    if(!_loc15_)
                                    {
                                       addr252:
                                       §§push(_loc3_.getFirstInternalPackIndexByCategoryAndContent(ServerTagConstants.CLIENT_GOOD_WHEEL_TOKEN,ServerTagConstants.CLIENT_WHEEL_SPIN_TOKEN));
                                       if(_loc14_ || Boolean(_loc3_))
                                       {
                                          addr266:
                                          _loc5_ = §§pop();
                                          if(_loc15_)
                                          {
                                          }
                                       }
                                       else
                                       {
                                          addr297:
                                          §§push(§§pop());
                                       }
                                    }
                                 }
                                 addr269:
                              }
                           }
                           addr218:
                           §§push(_loc3_.getFirstInternalPackIndexByCategoryAndContent(ServerTagConstants.CLIENT_GOOD_WHEEL_TOKEN,ServerTagConstants.CLIENT_WHEEL_BUFF_TOKEN));
                           if(_loc14_)
                           {
                              addr226:
                              §§push(§§pop());
                              if(!_loc15_)
                              {
                                 _loc5_ = §§pop();
                                 if(_loc14_ || Boolean(_loc3_))
                                 {
                                    addr237:
                                    §§goto(addr269);
                                 }
                                 else
                                 {
                                    addr289:
                                    §§push(_loc3_.getCategoryIndexByTabAndCategory(CityTreasuryTabProxy.GOODS_TAB_INDEX,ServerTagConstants.CLIENT_GOOD_GRANITE));
                                    if(_loc15_)
                                    {
                                    }
                                 }
                              }
                              else
                              {
                                 §§goto(addr266);
                              }
                           }
                           §§goto(addr297);
                        }
                        _loc4_ = §§pop();
                        if(_loc15_)
                        {
                           §§goto(addr218);
                        }
                     }
                     addr298:
                     _loc4_ = §§pop();
                  }
                  else
                  {
                     §§push(_loc9_.isTaggedGoodByTagName(ServerTagConstants.GOOD_KEY));
                     if(!(_loc15_ && Boolean(_loc3_)))
                     {
                        if(§§pop())
                        {
                           if(_loc14_)
                           {
                              §§goto(addr141);
                           }
                           §§goto(addr252);
                        }
                        else
                        {
                           §§push(_loc9_.isTaggedGoodByTagName(ServerTagConstants.CLIENT_GOOD_WHEEL_TOKEN));
                           if(!(_loc15_ && Boolean(param1)))
                           {
                              if(§§pop())
                              {
                                 if(!(_loc15_ && Boolean(this)))
                                 {
                                    §§push(_loc3_.getCategoryIndexByTabAndCategory(CityTreasuryTabProxy.GOODS_TAB_INDEX,ServerTagConstants.CLIENT_GOOD_WHEEL_TOKEN));
                                    if(!(_loc15_ && Boolean(this)))
                                    {
                                       §§push(§§pop());
                                       if(_loc14_)
                                       {
                                          §§goto(addr191);
                                       }
                                       §§goto(addr226);
                                    }
                                    §§goto(addr298);
                                 }
                                 §§goto(addr252);
                              }
                              else
                              {
                                 §§push(_loc9_.isTaggedGoodByTagName(ServerTagConstants.CLIENT_GOOD_GRANITE));
                              }
                           }
                        }
                        addr281:
                        if(§§pop())
                        {
                           if(_loc14_ || Boolean(param1))
                           {
                              §§goto(addr289);
                           }
                        }
                     }
                  }
               }
               if(§§pop())
               {
                  if(!(_loc15_ && Boolean(this)))
                  {
                     §§goto(addr218);
                  }
                  §§goto(addr269);
               }
               else
               {
                  §§push(_loc9_.isTaggedGoodByTagName(ServerTagConstants.CLIENT_WHEEL_SPIN_TOKEN));
                  if(_loc14_ || Boolean(this))
                  {
                     §§goto(addr249);
                  }
                  else
                  {
                     §§goto(addr281);
                  }
               }
            }
            §§push(_loc3_.getCategoryIndexByTabAndCategory(CityTreasuryTabProxy.GOODS_TAB_INDEX,ServerTagConstants.GOOD_DEXTRO));
            if(!(_loc15_ && Boolean(_loc2_)))
            {
               §§push(§§pop());
               if(!_loc15_)
               {
                  _loc4_ = §§pop();
                  if(!(_loc14_ || Boolean(_loc3_)))
                  {
                     §§goto(addr237);
                  }
               }
               else
               {
                  §§goto(addr298);
               }
            }
            else
            {
               §§goto(addr266);
            }
         }
         addr483:
         var _loc6_:Object = {
            "index":CityTreasuryTabProxy.GOODS_TAB_INDEX,
            "cat":_loc4_,
            "pack":_loc5_
         };
         if(!(_loc15_ && Boolean(_loc3_)))
         {
            if(!facade.hasMediator(CityTreasuryMediator.NAME))
            {
               _loc12_ = new PopupSettingsVo(PopupSettingsVo.FEATURE_POPUP);
               _loc12_.modal = true;
               if(_loc14_)
               {
                  _loc12_.viewClass = CityTreasuryLayer;
                  if(!_loc15_)
                  {
                     _loc12_.mediatorClass = CityTreasuryMediator;
                     if(!_loc15_)
                     {
                        _loc12_.mediatorName = CityTreasuryMediator.NAME;
                        if(_loc14_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
                  addr561:
                  facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc12_);
               }
               _loc12_.data = _loc6_;
               if(_loc14_)
               {
                  §§goto(addr561);
               }
            }
            §§goto(addr566);
         }
         _loc11_ = facade.retrieveMediator(CityTreasuryMediator.NAME) as CityTreasuryMediator;
         _loc11_.updateData(_loc6_);
         addr566:
      }
   }
}

