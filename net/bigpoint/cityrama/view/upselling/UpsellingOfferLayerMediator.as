package net.bigpoint.cityrama.view.upselling
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.cityTreasury.CityTreasuryProxy;
   import net.bigpoint.cityrama.model.cityTreasury.CityTreasuryTabProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigTagDTO;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.cityrama.view.upselling.ui.UpsellingOfferLayer;
   import net.bigpoint.cityrama.view.upselling.vo.UpsellingOfferLayerVo;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class UpsellingOfferLayerMediator extends Mediator implements IMediator, IDataReceiverMediator
   {
      public static const NAME:String = "UpsellingOfferLayerMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "UpsellingOfferLayerMediator";
      }
      
      private var _data:UpsellingOfferLayerVo;
      
      public function UpsellingOfferLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc3_))
         {
            super(param1,param2);
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1 is UpsellingOfferLayerVo)
            {
               if(_loc3_ || Boolean(param1))
               {
               }
            }
            §§goto(addr46);
         }
         this._data = param1 as UpsellingOfferLayerVo;
         if(_loc3_)
         {
            this.component.data = this._data;
         }
         addr46:
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.addListeners();
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.removeListeners();
         }
      }
      
      private function addListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.component);
            if(_loc2_ || _loc1_)
            {
               §§pop().addEventListener(UpsellingOfferLayer.SHOW_OFFER,this.onHandleShowOffer);
               if(_loc2_)
               {
                  §§push(this.component);
               }
            }
            §§pop().addEventListener(Event.CLOSE,this.finalCall);
         }
      }
      
      private function removeListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.component);
            if(_loc2_ || _loc1_)
            {
               §§pop().removeEventListener(UpsellingOfferLayer.SHOW_OFFER,this.onHandleShowOffer);
               if(_loc2_)
               {
                  §§push(this.component);
               }
            }
            §§pop().removeEventListener(Event.CLOSE,this.finalCall);
         }
      }
      
      private function finalCall(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
      }
      
      public function get component() : UpsellingOfferLayer
      {
         return super.viewComponent as UpsellingOfferLayer;
      }
      
      private function onHandleShowOffer(param1:Event) : void
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         var _loc6_:* = 0;
         var _loc7_:ConfigTagDTO = null;
         var _loc2_:Object = new Object();
         var _loc3_:CityTreasuryProxy = facade.retrieveProxy(CityTreasuryProxy.NAME) as CityTreasuryProxy;
         loop0:
         for each(_loc7_ in this._data.packConfig.configTags)
         {
            if(!(_loc12_ && Boolean(param1)))
            {
               var _loc10_:* = _loc7_.tagName;
               if(!_loc12_)
               {
                  §§push(ServerTagConstants.CLIENT_RESOURCE_REBUY_PACK);
                  if(!(_loc12_ && Boolean(this)))
                  {
                     §§push(_loc10_);
                     if(_loc11_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc11_)
                           {
                              §§push(0);
                              if(_loc11_)
                              {
                              }
                           }
                           else
                           {
                              addr195:
                              §§push(1);
                              if(!(_loc11_ || Boolean(_loc2_)))
                              {
                                 addr256:
                              }
                           }
                        }
                        else
                        {
                           §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_STARTER);
                           if(_loc11_)
                           {
                              §§push(_loc10_);
                              if(_loc11_ || Boolean(this))
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc11_)
                                    {
                                       §§goto(addr195);
                                    }
                                 }
                                 else
                                 {
                                    §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_STUDENT);
                                    if(_loc12_ && Boolean(_loc3_))
                                    {
                                    }
                                    addr259:
                                    if(§§pop() !== _loc10_)
                                    {
                                       §§push(5);
                                    }
                                 }
                              }
                              addr240:
                              if(§§pop() === §§pop())
                              {
                                 if(!(_loc12_ && Boolean(_loc2_)))
                                 {
                                    addr248:
                                    §§push(3);
                                    if(_loc11_ || Boolean(_loc3_))
                                    {
                                       §§goto(addr256);
                                    }
                                    else
                                    {
                                       addr264:
                                    }
                                 }
                              }
                              else
                              {
                                 §§goto(addr259);
                                 §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_FIRST_AID);
                              }
                           }
                           addr232:
                           §§push(_loc10_);
                           if(!(_loc12_ && Boolean(_loc3_)))
                           {
                              §§goto(addr240);
                           }
                           §§goto(addr259);
                        }
                        addr269:
                        loop1:
                        while(true)
                        {
                           switch(§§pop())
                           {
                              case 0:
                                 §§push(CityTreasuryTabProxy.CURRENCY_TAB_INDEX);
                                 if(_loc12_ && Boolean(_loc2_))
                                 {
                                    _loc6_ = §§pop();
                                    if(!_loc12_)
                                    {
                                       continue loop0;
                                    }
                                    §§goto(addr119);
                                 }
                                 §§push(§§pop());
                                 if(!_loc11_)
                                 {
                                    break;
                                 }
                                 _loc4_ = §§pop();
                                 if(!_loc11_)
                                 {
                                    continue loop0;
                                    break;
                                 }
                                 §§push(0);
                                 if(!_loc12_)
                                 {
                                    _loc5_ = §§pop();
                                    if(_loc11_)
                                    {
                                       §§push(_loc3_.getIndexOfPaymentPack(this._data.packConfig));
                                       if(_loc11_ || Boolean(_loc2_))
                                       {
                                          §§push(§§pop());
                                          if(_loc12_ && Boolean(this))
                                          {
                                             continue;
                                          }
                                       }
                                    }
                                 }
                                 else
                                 {
                                    addr116:
                                    _loc4_ = §§pop();
                                    if(_loc12_)
                                    {
                                       continue loop0;
                                    }
                                 }
                                 addr119:
                                 §§push(int(CityTreasuryProxy.starterPackCategories.indexOf(_loc7_.tagName)));
                                 if(_loc11_ || Boolean(_loc3_))
                                 {
                                    addr132:
                                    _loc5_ = §§pop();
                                    if(!_loc12_)
                                    {
                                       §§push(-1);
                                       if(!(_loc12_ && Boolean(this)))
                                       {
                                          break loop1;
                                       }
                                       continue;
                                    }
                                    continue loop0;
                                 }
                                 continue;
                              case 1:
                              case 2:
                              case 3:
                              case 4:
                                 §§push(CityTreasuryTabProxy.PACKS_TAB_INDEX);
                                 if(!_loc12_)
                                 {
                                    break;
                                 }
                                 §§goto(addr132);
                              default:
                                 continue loop0;
                           }
                           §§push(§§pop());
                           if(!(_loc11_ || Boolean(_loc2_)))
                           {
                              continue;
                           }
                           §§goto(addr116);
                        }
                        _loc6_ = §§pop();
                        if(!_loc11_)
                        {
                           continue;
                        }
                     }
                     addr216:
                     if(§§pop() === §§pop())
                     {
                        if(_loc11_ || Boolean(this))
                        {
                           §§push(2);
                           if(_loc12_)
                           {
                           }
                        }
                        else
                        {
                           §§goto(addr248);
                        }
                        §§goto(addr256);
                     }
                     else
                     {
                        §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_PRODUCTION);
                        if(_loc11_)
                        {
                           §§goto(addr232);
                        }
                        §§goto(addr259);
                     }
                  }
                  §§push(_loc10_);
                  if(_loc11_)
                  {
                     §§goto(addr216);
                  }
                  §§goto(addr259);
               }
               §§push(4);
               if(_loc11_)
               {
                  §§goto(addr264);
               }
               §§goto(addr269);
            }
         }
         if(_loc11_)
         {
            _loc2_.index = _loc4_;
            if(!_loc12_)
            {
               _loc2_.cat = _loc5_;
               if(_loc11_ || Boolean(_loc3_))
               {
                  _loc2_.pack = _loc6_;
                  if(_loc12_ && Boolean(this))
                  {
                  }
                  §§goto(addr318);
               }
               §§goto(addr316);
            }
         }
         sendNotification(ApplicationNotificationConstants.OPEN_CITY_TREASURY,_loc2_);
         if(_loc11_)
         {
            addr316:
            this.finalCall();
            §§goto(addr318);
         }
         addr318:
      }
   }
}

