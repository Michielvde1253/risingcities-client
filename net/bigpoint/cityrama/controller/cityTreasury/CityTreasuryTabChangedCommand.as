package net.bigpoint.cityrama.controller.cityTreasury
{
   import net.bigpoint.cityrama.model.cityTreasury.CityTreasuryTabProxy;
   import net.bigpoint.cityrama.view.cityTreasury.CityTreasuryCurrencyTabMediator;
   import net.bigpoint.cityrama.view.cityTreasury.CityTreasuryGoodsTabMediator;
   import net.bigpoint.cityrama.view.cityTreasury.CityTreasuryPackTabMediator;
   import net.bigpoint.cityrama.view.cityTreasury.CityTreasurySpecialTabMediator;
   import net.bigpoint.cityrama.view.cityTreasury.ui.components.CityTreasuryLayer;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CityTreasuryTabChangedCommand extends SimpleCommand implements ICommand
   {
      public function CityTreasuryTabChangedCommand()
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
         var _loc12_:Boolean = true;
         var _loc13_:Boolean = false;
         var _loc4_:CityTreasuryLayer = null;
         var _loc5_:* = 0;
         var _loc6_:* = 0;
         var _loc7_:CityTreasuryCurrencyTabMediator = null;
         var _loc8_:CityTreasuryGoodsTabMediator = null;
         var _loc9_:CityTreasurySpecialTabMediator = null;
         var _loc10_:CityTreasuryPackTabMediator = null;
         var _loc2_:Object = param1.getBody() as Object;
         var _loc3_:CityTreasuryTabProxy = facade.retrieveProxy(CityTreasuryTabProxy.NAME) as CityTreasuryTabProxy;
         if(!_loc13_)
         {
            if(!_loc2_.container)
            {
            }
            §§goto(addr404);
         }
         _loc4_ = _loc2_.container as CityTreasuryLayer;
         if(_loc12_ || Boolean(_loc3_))
         {
            §§push(int(_loc2_.category));
            if(!_loc13_)
            {
               _loc5_ = §§pop();
               if(_loc12_ || Boolean(param1))
               {
               }
               §§goto(addr81);
            }
            §§goto(addr80);
         }
         addr80:
         _loc6_ = §§pop();
         addr81:
         _loc7_ = facade.retrieveMediator(CityTreasuryCurrencyTabMediator.NAME) as CityTreasuryCurrencyTabMediator;
         _loc8_ = facade.retrieveMediator(CityTreasuryGoodsTabMediator.NAME) as CityTreasuryGoodsTabMediator;
         _loc9_ = facade.retrieveMediator(CityTreasurySpecialTabMediator.NAME) as CityTreasurySpecialTabMediator;
         _loc10_ = facade.retrieveMediator(CityTreasuryPackTabMediator.NAME) as CityTreasuryPackTabMediator;
         if(!_loc13_)
         {
            if(!_loc4_)
            {
            }
            §§goto(addr404);
         }
         §§push(_loc3_.currentTabIndex);
         if(!(_loc13_ && Boolean(_loc3_)))
         {
            var _loc11_:* = §§pop();
            if(_loc12_ || Boolean(param1))
            {
               §§push(CityTreasuryTabProxy.CURRENCY_TAB_INDEX);
               if(_loc12_)
               {
                  §§push(_loc11_);
                  if(!(_loc13_ && Boolean(_loc2_)))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!_loc13_)
                        {
                           §§push(0);
                           if(_loc13_)
                           {
                           }
                        }
                        else
                        {
                           addr343:
                           §§push(1);
                           if(_loc13_)
                           {
                              addr356:
                              §§push(_loc11_);
                              if(_loc13_)
                              {
                              }
                              if(§§pop() === §§pop())
                              {
                                 addr389:
                                 §§push(3);
                                 if(_loc13_ && Boolean(this))
                                 {
                                 }
                              }
                              else
                              {
                                 §§push(4);
                              }
                           }
                        }
                        addr402:
                     }
                     else
                     {
                        §§push(CityTreasuryTabProxy.GOODS_TAB_INDEX);
                        if(!(_loc13_ && Boolean(_loc2_)))
                        {
                           §§push(_loc11_);
                           if(!_loc13_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc12_ || Boolean(this))
                                 {
                                    §§goto(addr343);
                                 }
                                 §§goto(addr389);
                              }
                              else
                              {
                                 §§push(CityTreasuryTabProxy.PACKS_TAB_INDEX);
                                 if(!(_loc13_ && Boolean(_loc2_)))
                                 {
                                    §§goto(addr356);
                                 }
                              }
                              addr370:
                              §§goto(addr402);
                           }
                        }
                     }
                     §§goto(addr402);
                  }
                  if(§§pop() === §§pop())
                  {
                     if(_loc13_)
                     {
                     }
                     §§goto(addr389);
                  }
                  else
                  {
                     §§push(CityTreasuryTabProxy.SPECIALS_TAB_INDEX);
                     if(_loc12_ || Boolean(_loc3_))
                     {
                        addr387:
                        §§goto(addr356);
                        §§push(_loc11_);
                     }
                  }
               }
               §§goto(addr402);
            }
            §§push(2);
            if(_loc12_ || Boolean(this))
            {
               §§goto(addr370);
            }
            else
            {
               §§goto(addr387);
            }
         }
         switch(§§pop())
         {
            case 0:
               this.removeAllOtherMediators(CityTreasuryCurrencyTabMediator.NAME);
               if(_loc13_)
               {
                  addr255:
                  if(!_loc9_)
                  {
                     if(_loc12_ || Boolean(this))
                     {
                        addr264:
                        _loc9_ = new CityTreasurySpecialTabMediator(_loc4_);
                        if(!_loc13_)
                        {
                           facade.registerMediator(_loc9_);
                        }
                     }
                     addr284:
                     break;
                  }
                  _loc9_.init(_loc5_);
                  if(_loc12_ || Boolean(_loc3_))
                  {
                     §§goto(addr284);
                  }
                  break;
               }
               if(!_loc7_)
               {
                  if(_loc12_)
                  {
                     _loc7_ = new CityTreasuryCurrencyTabMediator(_loc4_);
                     if(_loc12_ || Boolean(this))
                     {
                        facade.registerMediator(_loc7_);
                     }
                  }
                  addr247:
                  break;
               }
               _loc7_.init(_loc5_,_loc6_);
               if(_loc12_ || Boolean(this))
               {
                  break;
               }
               §§goto(addr247);
               break;
            case 1:
               this.removeAllOtherMediators(CityTreasuryGoodsTabMediator.NAME);
               if(_loc12_)
               {
                  if(!_loc8_)
                  {
                     if(!(_loc13_ && Boolean(_loc2_)))
                     {
                        _loc8_ = new CityTreasuryGoodsTabMediator(_loc4_);
                        if(_loc12_ || Boolean(param1))
                        {
                           facade.registerMediator(_loc8_);
                        }
                     }
                     break;
                  }
                  _loc8_.init(_loc5_,_loc6_);
                  if(_loc13_ && Boolean(param1))
                  {
                     §§goto(addr247);
                  }
               }
               break;
            case 2:
               this.removeAllOtherMediators(CityTreasuryPackTabMediator.NAME);
               if(!(_loc13_ && Boolean(_loc2_)))
               {
                  if(!_loc10_)
                  {
                     if(!(_loc13_ && Boolean(_loc3_)))
                     {
                        _loc10_ = new CityTreasuryPackTabMediator(_loc4_);
                        if(_loc12_ || Boolean(this))
                        {
                           facade.registerMediator(_loc10_);
                        }
                     }
                     §§goto(addr247);
                  }
                  _loc10_.init(_loc5_);
                  if(!_loc13_)
                  {
                     §§goto(addr247);
                  }
               }
               §§goto(addr284);
            case 3:
               this.removeAllOtherMediators(CityTreasurySpecialTabMediator.NAME);
               if(!_loc13_)
               {
                  §§goto(addr255);
               }
               §§goto(addr264);
         }
         addr404:
         int(_loc2_.pack);
      }
      
      private function removeAllOtherMediators(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            §§push(param1);
            if(!(_loc2_ && Boolean(param1)))
            {
               §§push(CityTreasuryCurrencyTabMediator.NAME);
               if(!_loc2_)
               {
                  if(§§pop() != §§pop())
                  {
                     if(!(_loc2_ && Boolean(this)))
                     {
                        facade.removeMediator(CityTreasuryCurrencyTabMediator.NAME);
                        if(_loc2_)
                        {
                        }
                        addr97:
                        facade.removeMediator(CityTreasurySpecialTabMediator.NAME);
                        if(_loc3_)
                        {
                        }
                     }
                     addr103:
                     §§push(param1);
                     §§push(CityTreasuryPackTabMediator.NAME);
                  }
                  §§push(param1);
                  if(!(_loc2_ && _loc3_))
                  {
                     §§push(CityTreasuryGoodsTabMediator.NAME);
                     if(!_loc2_)
                     {
                        if(§§pop() != §§pop())
                        {
                           if(_loc3_)
                           {
                              facade.removeMediator(CityTreasuryGoodsTabMediator.NAME);
                              if(_loc3_)
                              {
                              }
                              §§goto(addr103);
                           }
                        }
                        §§push(param1);
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr103);
               }
               addr106:
               if(§§pop() != §§pop())
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr113);
            }
            §§push(CityTreasurySpecialTabMediator.NAME);
            if(_loc3_ || _loc2_)
            {
               if(§§pop() != §§pop())
               {
                  if(!_loc2_)
                  {
                     §§goto(addr97);
                  }
                  addr113:
                  return;
               }
               §§goto(addr103);
            }
            §§goto(addr106);
         }
         facade.removeMediator(CityTreasuryPackTabMediator.NAME);
         §§goto(addr106);
      }
   }
}

