package net.bigpoint.cityrama.view.miniLayer.components
{
   import flash.accessibility.*;
   import flash.debugger.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import mx.binding.*;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.detailViews.vo.EventChallengeStepDetailViewVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.shopBook.ui.components.NumericStepperComponent;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class CitySquareDepositItemRenderer extends ItemRenderer
   {
      public static const PLUS_CLICKED_FOR_MARKET:String = "PLUS_CLICKED_FOR_MARKET";
      
      public static const PLUS_CLICKED_FOR_REBUY:String = "PLUS_CLICKED_FOR_REBUY";
      
      public static const KEY_ENTER:String = "KEY_ENTER";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc2_)
      {
         PLUS_CLICKED_FOR_MARKET = "PLUS_CLICKED_FOR_MARKET";
         if(_loc2_)
         {
            PLUS_CLICKED_FOR_REBUY = "PLUS_CLICKED_FOR_REBUY";
            if(_loc2_ || _loc1_)
            {
            }
         }
         §§goto(addr51);
      }
      
      public static const VALUE_CHANGED:String = "VALUE_CHANGED";
      
      if(!_loc1_)
      {
         KEY_ENTER = "KEY_ENTER";
      }
      addr51:
      
      private var _985912867depositPlayerstockLabel:LocaLabel;
      
      private var _1345056391goodCardBoard:BriskImageDynaLib;
      
      private var _1354855362goodGroup:Group;
      
      private var _405102819goodIconBriskImageDynaLib:BriskImageDynaLib;
      
      private var _1358953527goodLabel:LocaLabel;
      
      private var _884864252numericStepper:NumericStepperComponent;
      
      private var _1849499341plusIcon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:EventChallengeStepDetailViewVo;
      
      private var _dataIsDirty:Boolean;
      
      public function CitySquareDepositItemRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
            if(!(_loc2_ && _loc2_))
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
               §§goto(addr62);
            }
         }
         this.autoDrawBackground = false;
         if(_loc1_ || Boolean(this))
         {
            addr62:
            this.height = 135;
            if(_loc1_)
            {
               this.width = 320;
               if(_loc1_)
               {
                  addr72:
                  this.mxmlContent = [this._CitySquareDepositItemRenderer_StickyNoteComponent1_c(),this._CitySquareDepositItemRenderer_VGroup1_c(),this._CitySquareDepositItemRenderer_Group2_i()];
               }
            }
            return;
         }
         §§goto(addr72);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:* = 0;
         if(!_loc3_)
         {
            super.commitProperties();
            if(_loc4_ || _loc3_)
            {
               §§push(this._data);
               if(_loc4_ || _loc3_)
               {
                  §§push(§§pop());
                  if(!_loc3_)
                  {
                     if(§§pop())
                     {
                        if(!_loc3_)
                        {
                           §§pop();
                           if(_loc4_ || Boolean(_loc1_))
                           {
                              §§push(this._dataIsDirty);
                              if(_loc3_)
                              {
                              }
                              addr81:
                              if(§§pop())
                              {
                                 addr464:
                                 if(_loc4_ || Boolean(_loc1_))
                                 {
                                    §§push(this.goodCardBoard);
                                    if(_loc4_)
                                    {
                                       addr367:
                                       §§push("eventgood_cardBoard_small");
                                       if(_loc4_)
                                       {
                                          §§pop().dynaBmpSourceName = §§pop();
                                          if(!_loc3_)
                                          {
                                             addr309:
                                             §§push(this.goodIconBriskImageDynaLib);
                                             if(!_loc3_)
                                             {
                                                §§push(this._data);
                                                if(_loc4_ || Boolean(this))
                                                {
                                                   §§push(§§pop().currentEventGfxId);
                                                   if(!(_loc3_ && _loc2_))
                                                   {
                                                      §§pop().dynaSWFFileName = §§pop().toString();
                                                      if(_loc3_)
                                                      {
                                                      }
                                                      addr189:
                                                      §§push(this.goodLabel);
                                                      if(!_loc3_)
                                                      {
                                                         §§push(LocaUtils);
                                                         §§push("rcl.citysquarequests.");
                                                         if(_loc4_)
                                                         {
                                                            §§push(§§pop() + this._data.currentEventLocaleId);
                                                         }
                                                         §§push("rcl.citysquarequests.");
                                                         if(!_loc3_)
                                                         {
                                                            addr230:
                                                            §§push(this._data);
                                                            if(!(_loc3_ && _loc2_))
                                                            {
                                                               §§push(§§pop().currentEventLocaleId);
                                                               if(!_loc3_)
                                                               {
                                                                  §§push(§§pop() + §§pop());
                                                                  if(!_loc3_)
                                                                  {
                                                                     §§push(§§pop() + ".goods.goodname.");
                                                                     if(_loc3_ && _loc3_)
                                                                     {
                                                                     }
                                                                     addr232:
                                                                     §§push(§§pop().getString(§§pop(),§§pop()));
                                                                     if(!(_loc3_ && Boolean(_loc1_)))
                                                                     {
                                                                        §§pop().text = §§pop();
                                                                        if(_loc4_)
                                                                        {
                                                                           §§goto(addr535);
                                                                        }
                                                                     }
                                                                     §§push(this.numericStepper);
                                                                     if(!(_loc3_ && Boolean(_loc1_)))
                                                                     {
                                                                        §§push(_loc1_);
                                                                        if(!(_loc3_ && Boolean(this)))
                                                                        {
                                                                           §§push(this._data.playerStock);
                                                                           if(!_loc3_)
                                                                           {
                                                                              if(§§pop() > 0)
                                                                              {
                                                                                 if(_loc4_ || Boolean(_loc1_))
                                                                                 {
                                                                                    §§push(1);
                                                                                    if(_loc3_ && Boolean(this))
                                                                                    {
                                                                                    }
                                                                                    §§goto(addr527);
                                                                                 }
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§push(0);
                                                                              }
                                                                              addr527:
                                                                              §§pop().setMaxMin(§§pop(),§§pop());
                                                                              if(!(_loc3_ && _loc3_))
                                                                              {
                                                                                 addr535:
                                                                                 §§push(this.plusIcon);
                                                                                 if(_loc4_)
                                                                                 {
                                                                                    §§push(this.plusIcon);
                                                                                    if(!_loc3_)
                                                                                    {
                                                                                       §§push(false);
                                                                                       if(_loc4_ || Boolean(this))
                                                                                       {
                                                                                          addr418:
                                                                                          §§push(§§pop());
                                                                                          if(_loc4_)
                                                                                          {
                                                                                             var _loc2_:* = §§pop();
                                                                                             if(_loc4_ || _loc2_)
                                                                                             {
                                                                                                §§pop().visible = §§pop();
                                                                                                if(!_loc3_)
                                                                                                {
                                                                                                   §§push(_loc2_);
                                                                                                   if(_loc4_ || _loc2_)
                                                                                                   {
                                                                                                      if(_loc4_)
                                                                                                      {
                                                                                                         §§pop().includeInLayout = §§pop();
                                                                                                         if(_loc4_ || _loc2_)
                                                                                                         {
                                                                                                            addr429:
                                                                                                            this.depositPlayerstockLabel.text = LocaUtils.getThousendSeperatedNumber(this._data.playerStock);
                                                                                                            if(_loc4_)
                                                                                                            {
                                                                                                            }
                                                                                                         }
                                                                                                         §§goto(addr539);
                                                                                                      }
                                                                                                   }
                                                                                                   addr421:
                                                                                                   §§pop().includeInLayout = §§pop();
                                                                                                   if(!(_loc3_ && Boolean(_loc1_)))
                                                                                                   {
                                                                                                      §§goto(addr429);
                                                                                                   }
                                                                                                }
                                                                                                addr420:
                                                                                                §§goto(addr421);
                                                                                             }
                                                                                             addr419:
                                                                                             §§goto(addr420);
                                                                                             §§push(_loc2_);
                                                                                          }
                                                                                          §§pop().visible = §§pop();
                                                                                          §§goto(addr419);
                                                                                       }
                                                                                       addr417:
                                                                                       _loc2_ = §§pop();
                                                                                       §§goto(addr418);
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       addr415:
                                                                                       §§push(true);
                                                                                    }
                                                                                    §§goto(addr417);
                                                                                    §§push(§§pop());
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    addr399:
                                                                                    §§pop().toolTip = LocaUtils.getString("rcl.citysquare.popup.tooltips","rcl.citysquare.popup.tooltips.depositminilayer.marketlink");
                                                                                    if(!(_loc3_ && Boolean(this)))
                                                                                    {
                                                                                       addr413:
                                                                                       §§goto(addr415);
                                                                                       §§push(this.plusIcon);
                                                                                       §§push(this.plusIcon);
                                                                                    }
                                                                                 }
                                                                                 this.numericStepper.setLimit(_loc1_);
                                                                                 §§goto(addr539);
                                                                              }
                                                                              addr539:
                                                                              return;
                                                                              §§push(§§pop());
                                                                           }
                                                                           §§push(§§pop());
                                                                           if(_loc3_)
                                                                           {
                                                                           }
                                                                           §§goto(addr527);
                                                                        }
                                                                     }
                                                                     §§goto(addr535);
                                                                  }
                                                               }
                                                               addr231:
                                                               §§goto(addr232);
                                                               §§push(§§pop() + §§pop());
                                                            }
                                                            §§goto(addr231);
                                                            §§push(§§pop().localeId);
                                                         }
                                                         §§goto(addr230);
                                                         §§push(this._data);
                                                      }
                                                      else
                                                      {
                                                         addr372:
                                                         §§push(LocaUtils);
                                                         §§push("rcl.goods.goodname");
                                                         §§push("rcl.goods.goodname.");
                                                         if(_loc4_)
                                                         {
                                                            §§push(§§pop() + this._data.localeId);
                                                         }
                                                         §§push(§§pop().getString(§§pop(),§§pop()));
                                                      }
                                                      §§pop().text = §§pop();
                                                      if(_loc4_ || _loc2_)
                                                      {
                                                         §§push(this.plusIcon);
                                                         if(!(_loc3_ && _loc2_))
                                                         {
                                                            §§goto(addr399);
                                                         }
                                                         §§goto(addr413);
                                                      }
                                                      §§goto(addr232);
                                                   }
                                                   addr131:
                                                   §§push(§§pop() + "_gui_resources_icons");
                                                   if(!_loc3_)
                                                   {
                                                      §§pop().dynaLibName = §§pop();
                                                      if(_loc4_ || _loc3_)
                                                      {
                                                         §§push(this.goodIconBriskImageDynaLib);
                                                         if(!_loc3_)
                                                         {
                                                            §§push("ressource_");
                                                            if(!(_loc3_ && _loc2_))
                                                            {
                                                               §§push(this._data);
                                                               if(_loc4_)
                                                               {
                                                                  §§push(§§pop().gfxId);
                                                                  if(_loc4_ || _loc3_)
                                                                  {
                                                                     §§push(§§pop() + §§pop());
                                                                     if(_loc3_)
                                                                     {
                                                                     }
                                                                  }
                                                                  addr356:
                                                                  §§pop().dynaBmpSourceName = §§pop();
                                                                  if(!(_loc3_ && _loc3_))
                                                                  {
                                                                     §§push(this.goodCardBoard);
                                                                  }
                                                                  §§goto(addr232);
                                                               }
                                                               addr346:
                                                               §§push(§§pop() + §§pop());
                                                               if(!(_loc3_ && Boolean(this)))
                                                               {
                                                                  addr354:
                                                                  §§push(§§pop() + "_medium");
                                                               }
                                                               §§goto(addr356);
                                                            }
                                                            else
                                                            {
                                                               addr343:
                                                               §§push(this._data);
                                                            }
                                                            §§goto(addr346);
                                                            §§push(§§pop().gfxId);
                                                         }
                                                         §§goto(addr539);
                                                      }
                                                      §§goto(addr429);
                                                   }
                                                   §§push("_medium");
                                                   if(!(_loc3_ && _loc2_))
                                                   {
                                                      §§push(§§pop() + §§pop());
                                                      if(_loc4_ || _loc3_)
                                                      {
                                                         §§pop().dynaBmpSourceName = §§pop();
                                                         if(!_loc3_)
                                                         {
                                                            §§goto(addr189);
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr354);
                                                      }
                                                      §§goto(addr232);
                                                   }
                                                   §§goto(addr354);
                                                }
                                                addr130:
                                                §§goto(addr131);
                                                §§push(§§pop().currentEventGfxId);
                                             }
                                             §§pop().dynaSWFFileName = null;
                                             if(!(_loc3_ && Boolean(_loc1_)))
                                             {
                                                §§push(this.goodIconBriskImageDynaLib);
                                                if(_loc4_ || _loc2_)
                                                {
                                                   addr327:
                                                   §§push("gui_resources_icons");
                                                   if(!_loc3_)
                                                   {
                                                      §§pop().dynaLibName = §§pop();
                                                      if(_loc3_)
                                                      {
                                                      }
                                                   }
                                                   §§goto(addr343);
                                                }
                                             }
                                             §§goto(addr539);
                                          }
                                          §§push(this.goodIconBriskImageDynaLib);
                                       }
                                       §§pop().dynaBmpSourceName = §§pop();
                                       if(_loc4_)
                                       {
                                          addr370:
                                          §§goto(addr372);
                                          §§push(this.goodLabel);
                                       }
                                    }
                                    §§goto(addr367);
                                    §§push("ressource_cardboard1_small");
                                 }
                                 _loc1_ = Math.min(_loc1_,this._data.playerStock);
                                 if(!_loc3_)
                                 {
                                    §§goto(addr232);
                                 }
                                 §§goto(addr539);
                              }
                              else
                              {
                                 §§push(this.goodIconBriskImageDynaLib);
                                 if(!(_loc3_ && Boolean(_loc1_)))
                                 {
                                    §§goto(addr309);
                                 }
                              }
                              §§push("ressource_");
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§goto(addr343);
                              }
                              §§goto(addr356);
                           }
                           addr441:
                           §§push(this._data.eventStockTarget);
                           if(!(_loc3_ && _loc3_))
                           {
                              §§push(int(§§pop() - this._data.eventStock));
                              if(_loc4_ || Boolean(_loc1_))
                              {
                                 _loc1_ = §§pop();
                                 if(!_loc3_)
                                 {
                                    §§goto(addr464);
                                 }
                                 §§goto(addr232);
                              }
                           }
                           §§goto(addr464);
                        }
                        §§push(§§pop());
                        if(_loc3_)
                        {
                        }
                        §§goto(addr81);
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc4_ || _loc2_)
                     {
                     }
                     §§goto(addr370);
                  }
                  §§goto(addr539);
               }
               addr80:
               §§goto(addr81);
               §§push(§§pop().targetGoodIsEventGood);
            }
            this._dataIsDirty = false;
            if(!_loc3_)
            {
               §§push(this._data);
               if(_loc4_ || Boolean(this))
               {
                  §§goto(addr80);
               }
               §§goto(addr441);
            }
            §§goto(addr413);
         }
         §§push(this.goodIconBriskImageDynaLib);
         if(_loc4_)
         {
            §§goto(addr130);
            §§push(this._data);
         }
         §§goto(addr327);
      }
      
      private function onStepperChanged(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            param1.stopImmediatePropagation();
            if(_loc2_)
            {
               if(param1 is KeyboardEvent)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr77);
               }
            }
            if((param1 as KeyboardEvent).charCode == Keyboard.ENTER)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  dispatchEvent(new Event(KEY_ENTER,true));
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr77);
               }
            }
         }
         dispatchEvent(new Event(VALUE_CHANGED,true));
         addr77:
      }
      
      private function onPlusClicked(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            dispatchEvent(new Event(PLUS_CLICKED_FOR_MARKET,true,true));
         }
      }
      
      public function get listData() : Object
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Object = {};
         if(!_loc2_)
         {
            _loc1_.goodCid = this._data.targetGoodCid;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr43);
         }
         _loc1_.amount = this.numericStepper.value;
         addr43:
         return _loc1_;
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            §§push(param1 is EventChallengeStepDetailViewVo);
            if(!(_loc3_ && _loc3_))
            {
               if(§§pop())
               {
                  addr65:
                  if(!(_loc3_ && _loc2_))
                  {
                     §§push(RandomUtilities.isUnEqual(param1,this._data));
                  }
                  super.data = param1;
                  if(_loc2_ || Boolean(param1))
                  {
                     addr75:
                     this._data = param1 as EventChallengeStepDetailViewVo;
                     if(!_loc3_)
                     {
                        addr82:
                        invalidateProperties();
                     }
                  }
               }
            }
            if(§§pop())
            {
               if(!_loc3_)
               {
                  this._dataIsDirty = true;
                  if(_loc2_)
                  {
                     §§goto(addr65);
                  }
                  §§goto(addr75);
               }
               §§goto(addr82);
            }
         }
      }
      
      public function get depositData() : EventChallengeStepDetailViewVo
      {
         return this._data;
      }
      
      private function handleGoodOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            if(this._data)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr43);
         }
         dispatchEvent(new UIInfolayerDispatcherEvent(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER,UIInfolayerDispatcherEvent.CALLER_TYPE_GOOD,this._data.targetGoodCid));
         addr43:
      }
      
      private function handleGoodOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            dispatchEvent(new UIInfolayerDispatcherEvent(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER));
         }
      }
      
      private function _CitySquareDepositItemRenderer_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.height = 125;
            if(_loc3_)
            {
            }
            §§goto(addr42);
         }
         _loc1_.horizontalCenter = 0;
         if(!_loc2_)
         {
            addr42:
            _loc1_.top = 0;
            if(!(_loc2_ && _loc3_))
            {
               addr59:
               _loc1_.width = 320;
               if(_loc3_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
            return _loc1_;
         }
         §§goto(addr59);
      }
      
      private function _CitySquareDepositItemRenderer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc3_)
            {
               _loc1_.left = 124;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.percentWidth = 90;
                  if(!_loc3_)
                  {
                     _loc1_.height = 100;
                     if(!_loc3_)
                     {
                        _loc1_.gap = 0;
                        if(_loc3_)
                        {
                        }
                        addr89:
                        if(!_loc1_.document)
                        {
                           if(_loc3_ && Boolean(this))
                           {
                           }
                        }
                     }
                     _loc1_.top = 10;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr89);
                  }
               }
               §§goto(addr102);
            }
            §§goto(addr99);
         }
         _loc1_.mxmlContent = [this._CitySquareDepositItemRenderer_VGroup2_c(),this._CitySquareDepositItemRenderer_HGroup1_c(),this._CitySquareDepositItemRenderer_NumericStepperComponent1_i()];
         if(_loc2_ || _loc3_)
         {
            §§goto(addr89);
         }
         addr99:
         _loc1_.document = this;
         addr102:
         return _loc1_;
      }
      
      private function _CitySquareDepositItemRenderer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr77);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.verticalAlign = "bottom";
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
                  _loc1_.gap = 0;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr87);
               }
               §§goto(addr77);
            }
            _loc1_.mxmlContent = [this._CitySquareDepositItemRenderer_LocaLabel1_i(),this._CitySquareDepositItemRenderer_Group1_c()];
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr77);
            }
            §§goto(addr87);
         }
         addr77:
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               addr87:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _CitySquareDepositItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 90;
            if(_loc2_ || _loc3_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(_loc2_)
               {
               }
               §§goto(addr99);
            }
            §§goto(addr78);
         }
         _loc1_.styleName = "depositPlayerstockLabel";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.id = "goodLabel";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     §§goto(addr78);
                  }
               }
            }
            addr78:
            _loc1_.document = this;
            if(!(_loc3_ && _loc3_))
            {
               addr88:
               this.goodLabel = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr99);
            }
            BindingManager.executeBindings(this,"goodLabel",this.goodLabel);
            addr99:
            return _loc1_;
         }
         §§goto(addr88);
      }
      
      private function _CitySquareDepositItemRenderer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.height = 4;
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _CitySquareDepositItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(!_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.width = 165;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.height = 20;
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
               §§goto(addr90);
            }
            _loc1_.mxmlContent = [this._CitySquareDepositItemRenderer_BriskImageDynaLib1_c(),this._CitySquareDepositItemRenderer_LocaLabel2_i()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            §§goto(addr90);
         }
         _loc1_.document = this;
         addr90:
         return _loc1_;
      }
      
      private function _CitySquareDepositItemRenderer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaBmpSourceName = "icon_product";
            if(!_loc2_)
            {
               _loc1_.dynaLibName = "gui_popups_storagePopup";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr50);
               }
            }
         }
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      private function _CitySquareDepositItemRenderer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc2_)
            {
               _loc1_.styleName = "depositPlayerstockLabel";
               if(!_loc3_)
               {
                  _loc1_.id = "depositPlayerstockLabel";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                        §§goto(addr83);
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr83);
               }
            }
         }
         this.depositPlayerstockLabel = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr83);
         }
         addr83:
         BindingManager.executeBindings(this,"depositPlayerstockLabel",this.depositPlayerstockLabel);
         return _loc1_;
      }
      
      private function _CitySquareDepositItemRenderer_NumericStepperComponent1_i() : NumericStepperComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:NumericStepperComponent = new NumericStepperComponent();
         if(!_loc2_)
         {
            _loc1_.width = 175;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr56);
         }
         _loc1_.addEventListener("change",this.__numericStepper_change);
         if(!_loc2_)
         {
            _loc1_.addEventListener("keyUp",this.__numericStepper_keyUp);
            if(_loc3_)
            {
               _loc1_.id = "numericStepper";
               if(_loc3_)
               {
                  §§goto(addr56);
               }
            }
            addr56:
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr88:
                  BindingManager.executeBindings(this,"numericStepper",this.numericStepper);
               }
               §§goto(addr94);
            }
            this.numericStepper = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr88);
            }
            §§goto(addr94);
         }
         addr94:
         return _loc1_;
      }
      
      public function __numericStepper_change(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.onStepperChanged(param1);
         }
      }
      
      public function __numericStepper_keyUp(param1:KeyboardEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.onStepperChanged(param1);
         }
      }
      
      private function _CitySquareDepositItemRenderer_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.top = 10;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.mxmlContent = [this._CitySquareDepositItemRenderer_BriskImageDynaLib2_i(),this._CitySquareDepositItemRenderer_BriskImageDynaLib3_i(),this._CitySquareDepositItemRenderer_BriskMCDynaLib1_c(),this._CitySquareDepositItemRenderer_BriskImageDynaLib4_i()];
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.id = "goodGroup";
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(_loc1_))
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
               }
               §§goto(addr102);
            }
            §§goto(addr96);
         }
         this.goodGroup = _loc1_;
         if(!_loc3_)
         {
            addr96:
            BindingManager.executeBindings(this,"goodGroup",this.goodGroup);
            §§goto(addr102);
         }
         addr102:
         return _loc1_;
      }
      
      private function _CitySquareDepositItemRenderer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaBmpSourceName = "ressource_cardboard3_small";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaLibName = "gui_popups_storagePopup";
               if(!_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr75);
               }
               §§goto(addr63);
            }
            _loc1_.top = 0;
            if(_loc2_)
            {
               _loc1_.addEventListener("rollOver",this.__goodCardBoard_rollOver);
               if(_loc2_)
               {
                  addr63:
                  _loc1_.addEventListener("rollOut",this.__goodCardBoard_rollOut);
                  if(_loc2_)
                  {
                     addr70:
                     _loc1_.id = "goodCardBoard";
                     if(_loc2_)
                     {
                        addr75:
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                           §§goto(addr102);
                        }
                        this.goodCardBoard = _loc1_;
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr102);
               }
               §§goto(addr70);
            }
            §§goto(addr75);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr75);
         }
         addr102:
         BindingManager.executeBindings(this,"goodCardBoard",this.goodCardBoard);
         return _loc1_;
      }
      
      public function __goodCardBoard_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleGoodOver(param1);
         }
      }
      
      public function __goodCardBoard_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleGoodOut(param1);
         }
      }
      
      private function _CitySquareDepositItemRenderer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_)
               {
               }
               addr103:
               this.goodIconBriskImageDynaLib = _loc1_;
               if(_loc3_)
               {
                  addr108:
                  BindingManager.executeBindings(this,"goodIconBriskImageDynaLib",this.goodIconBriskImageDynaLib);
               }
               §§goto(addr114);
            }
            _loc1_.horizontalCenter = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.addEventListener("rollOver",this.__goodIconBriskImageDynaLib_rollOver);
               if(_loc3_)
               {
               }
               §§goto(addr108);
            }
            _loc1_.addEventListener("rollOut",this.__goodIconBriskImageDynaLib_rollOut);
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.id = "goodIconBriskImageDynaLib";
               if(!(_loc2_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     addr114:
                     return _loc1_;
                  }
                  §§goto(addr103);
               }
            }
            §§goto(addr108);
         }
         _loc1_.document = this;
         if(_loc3_ || _loc2_)
         {
         }
         §§goto(addr103);
      }
      
      public function __goodIconBriskImageDynaLib_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleGoodOver(param1);
         }
      }
      
      public function __goodIconBriskImageDynaLib_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this.handleGoodOut(param1);
         }
      }
      
      private function _CitySquareDepositItemRenderer_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
                  addr73:
                  _loc1_.document = this;
               }
               §§goto(addr76);
            }
            §§goto(addr63);
         }
         _loc1_.top = -10;
         if(!_loc3_)
         {
            addr63:
            _loc1_.height = 20;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr73);
                  }
               }
            }
            §§goto(addr76);
         }
         addr76:
         return _loc1_;
      }
      
      private function _CitySquareDepositItemRenderer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "ui_mainbar_icon_add";
               if(!_loc2_)
               {
                  _loc1_.top = 1;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.right = 1;
                     if(_loc3_ || Boolean(this))
                     {
                        _loc1_.addEventListener("click",this.__plusIcon_click);
                        if(_loc3_)
                        {
                           _loc1_.addEventListener("mouseOver",this.__plusIcon_mouseOver);
                           if(_loc3_ || Boolean(_loc1_))
                           {
                           }
                           addr83:
                           _loc1_.id = "plusIcon";
                           if(_loc3_ || Boolean(this))
                           {
                           }
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr110);
               }
               _loc1_.addEventListener("mouseOut",this.__plusIcon_mouseOut);
               if(_loc3_)
               {
                  §§goto(addr83);
               }
               §§goto(addr110);
            }
            BindingManager.executeBindings(this,"plusIcon",this.plusIcon);
            §§goto(addr110);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr83);
            }
            §§goto(addr110);
         }
         addr110:
         this.plusIcon = _loc1_;
         if(_loc2_ && Boolean(_loc1_))
         {
         }
         return _loc1_;
      }
      
      public function __plusIcon_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.onPlusClicked(param1);
         }
      }
      
      public function __plusIcon_mouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            §§push(this.plusIcon);
            if(!(_loc3_ && _loc2_))
            {
               addr67:
               §§push(this.plusIcon);
               if(_loc2_ || Boolean(this))
               {
                  §§pop().scaleX = §§pop().scaleX + 0.05;
                  if(!(_loc3_ && _loc2_))
                  {
                     §§push(this.plusIcon);
                  }
               }
               §§pop().scaleY = §§pop().scaleY + 0.05;
            }
            §§goto(addr67);
            §§push(this.plusIcon);
         }
      }
      
      public function __plusIcon_mouseOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(this.plusIcon);
            if(!_loc2_)
            {
               §§push(1);
               if(!_loc2_)
               {
                  §§pop().scaleX = §§pop();
                  if(_loc2_)
                  {
                  }
                  §§goto(addr30);
               }
               §§goto(addr29);
            }
            addr28:
            addr29:
            §§pop().scaleY = §§pop();
            addr30:
            return;
            §§push(1);
         }
         §§goto(addr28);
         §§push(this.plusIcon);
      }
      
      [Bindable(event="propertyChange")]
      public function get depositPlayerstockLabel() : LocaLabel
      {
         return this._985912867depositPlayerstockLabel;
      }
      
      public function set depositPlayerstockLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._985912867depositPlayerstockLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._985912867depositPlayerstockLabel = param1;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"depositPlayerstockLabel",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get goodCardBoard() : BriskImageDynaLib
      {
         return this._1345056391goodCardBoard;
      }
      
      public function set goodCardBoard(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1345056391goodCardBoard;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(_loc2_))
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"goodCardBoard",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._1345056391goodCardBoard = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            addr67:
            return;
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get goodGroup() : Group
      {
         return this._1354855362goodGroup;
      }
      
      public function set goodGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1354855362goodGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1354855362goodGroup = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(this)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"goodGroup",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get goodIconBriskImageDynaLib() : BriskImageDynaLib
      {
         return this._405102819goodIconBriskImageDynaLib;
      }
      
      public function set goodIconBriskImageDynaLib(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._405102819goodIconBriskImageDynaLib;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._405102819goodIconBriskImageDynaLib = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"goodIconBriskImageDynaLib",_loc2_,param1));
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get goodLabel() : LocaLabel
      {
         return this._1358953527goodLabel;
      }
      
      public function set goodLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1358953527goodLabel;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1358953527goodLabel = param1;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"goodLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get numericStepper() : NumericStepperComponent
      {
         return this._884864252numericStepper;
      }
      
      public function set numericStepper(param1:NumericStepperComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._884864252numericStepper;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"numericStepper",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._884864252numericStepper = param1;
         if(_loc3_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && _loc3_))
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get plusIcon() : BriskImageDynaLib
      {
         return this._1849499341plusIcon;
      }
      
      public function set plusIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1849499341plusIcon;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1849499341plusIcon = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"plusIcon",_loc2_,param1));
         addr67:
      }
   }
}

