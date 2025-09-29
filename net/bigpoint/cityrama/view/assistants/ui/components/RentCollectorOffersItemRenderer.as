package net.bigpoint.cityrama.view.assistants.ui.components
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
   import mx.core.UIComponent;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.assistants.vo.RentCollectorVo;
   import net.bigpoint.cityrama.view.common.FilterUtils;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   use namespace mx_internal;
   
   public class RentCollectorOffersItemRenderer extends ItemRenderer implements IBindingClient
   {
      public static const EVENT_PURCHASE:String = "EVENT_PURCHASE";
      
      public static const EVENT_TREASURY:String = "EVENT_TREASURY";
      
      public static const EVENT_PAYMENT:String = "EVENT_PAYMENT";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         EVENT_PURCHASE = "EVENT_PURCHASE";
         if(!(_loc2_ && _loc1_))
         {
            EVENT_TREASURY = "EVENT_TREASURY";
            if(_loc1_)
            {
            }
         }
         EVENT_PAYMENT = "EVENT_PAYMENT";
      }
      
      private var _1670087799assistantIcon:BriskImageDynaLib;
      
      private var _1332194002background:BriskImageDynaLib;
      
      private var _949820541flavourLabel:LocaLabel;
      
      private var _1221270899header:LocaLabel;
      
      private var _1115260014headerBG:BriskImageDynaLib;
      
      private var _945498328paymentButton:MultistateButton;
      
      private var _2131928199paymentButtonGroup:Group;
      
      private var _868554306paymentHoverLabel:LocaLabel;
      
      private var _805360694paymentSaleBadge:BriskImageDynaLib;
      
      private var _1287581744paymentSparkle:BriskImageDynaLib;
      
      private var _1082037139purchaseButton:MultistateButton;
      
      private var _128319588saleBadge:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:RentCollectorVo;
      
      private var _isDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function RentCollectorOffersItemRenderer()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc3_ && _loc2_))
         {
            §§push(null);
            if(!_loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               if(!(_loc3_ && _loc2_))
               {
                  addr102:
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[1] = this._RentCollectorOffersItemRenderer_bindingsSetup();
                  if(_loc4_ || _loc2_)
                  {
                     §§push(§§newactivation());
                     if(_loc4_)
                     {
                        §§pop().§§slot[2] = [];
                        if(_loc4_)
                        {
                           §§push(§§newactivation());
                           if(_loc3_)
                           {
                           }
                           §§pop().§§slot[5]["init"](null);
                           addr167:
                           if(!_loc3_)
                           {
                              addr186:
                              _watcherSetupUtil.setup(this,function(param1:String):*
                              {
                                 return target[param1];
                              },function(param1:String):*
                              {
                                 return RentCollectorOffersItemRenderer[param1];
                              },bindings,watchers);
                              if(_loc4_ || _loc1_)
                              {
                                 addr202:
                                 mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                 if(!(_loc3_ && _loc1_))
                                 {
                                    mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                    if(_loc4_ || _loc1_)
                                    {
                                       this.autoDrawBackground = false;
                                       if(_loc3_ && Boolean(this))
                                       {
                                       }
                                       addr276:
                                       this.mxmlContent = [this._RentCollectorOffersItemRenderer_Group1_c()];
                                       if(_loc4_ || _loc1_)
                                       {
                                       }
                                    }
                                    this.addEventListener("creationComplete",this.___RentCollectorOffersItemRenderer_ItemRenderer1_creationComplete);
                                    if(_loc4_)
                                    {
                                       this.addEventListener("rollOver",this.___RentCollectorOffersItemRenderer_ItemRenderer1_rollOver);
                                       if(_loc4_ || _loc2_)
                                       {
                                       }
                                    }
                                    addr307:
                                    this.addEventListener("rollOut",this.___RentCollectorOffersItemRenderer_ItemRenderer1_rollOut);
                                    if(_loc3_)
                                    {
                                    }
                                 }
                              }
                           }
                        }
                        addr318:
                        loop0:
                        while(true)
                        {
                           §§push(§§newactivation());
                           loop1:
                           while(true)
                           {
                              §§push(§§pop().§§slot[4]);
                              loop2:
                              while(true)
                              {
                                 §§push(§§newactivation());
                                 while(§§pop() < §§pop().§§slot[1].length)
                                 {
                                    Binding(bindings[i]).execute();
                                    if(!_loc4_)
                                    {
                                       break;
                                    }
                                    §§push(§§newactivation());
                                    if(_loc4_ || _loc1_)
                                    {
                                       §§push(§§pop().§§slot[4]);
                                       if(_loc4_)
                                       {
                                          §§push(uint(§§pop() + 1));
                                          if(!_loc3_)
                                          {
                                             §§push(§§newactivation());
                                             if(_loc4_ || _loc1_)
                                             {
                                                §§pop().§§slot[4] = §§pop();
                                                if(_loc3_)
                                                {
                                                   break;
                                                }
                                                continue loop0;
                                             }
                                             continue;
                                          }
                                       }
                                       continue loop2;
                                    }
                                    continue loop1;
                                 }
                                 return;
                              }
                           }
                        }
                     }
                     addr147:
                     §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_assistants_ui_components_RentCollectorOffersItemRendererWatcherSetupUtil");
                     if(_loc4_ || Boolean(this))
                     {
                        addr159:
                        §§push(§§newactivation());
                        if(!(_loc3_ && _loc2_))
                        {
                           §§goto(addr167);
                        }
                        addr315:
                        §§pop().§§slot[4] = 0;
                        §§goto(addr318);
                     }
                  }
                  §§goto(addr315);
                  §§push(§§newactivation());
               }
               this.width = 184;
               if(_loc4_ || _loc1_)
               {
                  addr266:
                  this.height = 286;
                  if(!(_loc3_ && _loc1_))
                  {
                     §§goto(addr276);
                  }
                  §§goto(addr307);
               }
               §§goto(addr318);
            }
            §§pop().§§slot[5] = §§pop();
            if(!_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(!_loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!(_loc3_ && _loc1_))
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc4_ || Boolean(this))
                        {
                           super();
                           if(_loc4_)
                           {
                           }
                        }
                        §§goto(addr266);
                     }
                     §§goto(addr186);
                  }
                  addr144:
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                     §§goto(addr147);
                  }
                  §§goto(addr167);
               }
               mx_internal::_document = this;
               if(!(_loc3_ && _loc2_))
               {
                  §§push(§§newactivation());
                  if(!(_loc3_ && _loc2_))
                  {
                     §§goto(addr102);
                  }
                  §§goto(addr315);
               }
               §§goto(addr202);
            }
            §§goto(addr102);
         }
         §§pop().§§slot[3] = this;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_watcherSetupUtil == null)
            {
               if(_loc4_ || _loc1_)
               {
                  §§goto(addr144);
               }
               §§goto(addr102);
            }
            §§goto(addr186);
         }
         §§goto(addr159);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            RentCollectorOffersItemRenderer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            UIComponent(this.purchaseButton.labelDisplay).setStyle("fontSize",13);
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.commitProperties();
            if(!_loc3_)
            {
               §§push(Boolean(this._data));
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc2_ || _loc1_)
                     {
                        §§pop();
                        if(!_loc3_)
                        {
                           §§push(this._isDirty);
                           if(_loc3_ && Boolean(this))
                           {
                           }
                        }
                        §§goto(addr59);
                     }
                     §§push(§§pop());
                  }
               }
               if(§§pop())
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     this._isDirty = false;
                     if(_loc2_)
                     {
                     }
                     addr153:
                     §§push(this.purchaseButton);
                     if(!(_loc3_ && _loc3_))
                     {
                        §§push(this._data);
                        if(_loc2_)
                        {
                           §§push(§§pop().isAffordable);
                           if(_loc2_)
                           {
                              §§push(!§§pop());
                           }
                           §§pop().showPlus = §§pop();
                           if(!_loc3_)
                           {
                              §§push(this.purchaseButton);
                           }
                           §§goto(addr219);
                        }
                        addr177:
                        §§pop().priceToConfirm = §§pop().price;
                        if(!_loc3_)
                        {
                           §§goto(addr181);
                        }
                        §§goto(addr219);
                     }
                     §§goto(addr177);
                     §§push(this._data);
                  }
                  §§goto(addr59);
               }
               §§goto(addr181);
            }
            this.header.text = this._data.headerText;
            if(_loc2_)
            {
               this.flavourLabel.text = this._data.flavourText;
               if(_loc2_ || _loc3_)
               {
                  addr59:
                  var _loc1_:*;
                  this.paymentButtonGroup.visible = _loc1_ = this._data.isExternalPaymentPack;
                  this.paymentButtonGroup.includeInLayout = _loc1_;
                  if(!_loc3_)
                  {
                     this.background.briskDynaVo = this._data.backgroundGfx;
                     if(!(_loc3_ && _loc3_))
                     {
                        this.assistantIcon.briskDynaVo = this._data.iconGfx;
                        if(_loc2_)
                        {
                        }
                        addr181:
                        §§push(this.paymentSparkle);
                        §§push(this.paymentSparkle);
                        §§push(this._data.saleActive);
                        if(_loc2_)
                        {
                           §§push(!§§pop());
                        }
                        §§pop().includeInLayout = §§pop().visible = §§pop();
                        if(_loc3_)
                        {
                        }
                        §§goto(addr286);
                     }
                     §§goto(addr199);
                  }
                  this.paymentHoverLabel.text = this._data.paymentHoverText;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr199);
               }
               §§goto(addr219);
            }
            §§goto(addr181);
         }
         §§push(this.purchaseButton);
         if(!_loc3_)
         {
            §§pop().label = LocaUtils.getThousendSeperatedNumber(this._data.price);
            if(_loc2_ || _loc2_)
            {
               §§goto(addr153);
            }
            addr199:
            this.paymentSaleBadge.visible = _loc1_ = this._data.saleActive;
            this.paymentSaleBadge.includeInLayout = _loc1_;
            if(_loc2_ || _loc3_)
            {
               addr219:
               §§push(this.saleBadge);
               §§push(this.saleBadge);
               if(!(_loc3_ && _loc3_))
               {
                  addr276:
                  §§push(this._data);
                  if(!_loc3_)
                  {
                     addr279:
                     §§push(§§pop().saleActive);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§push(§§pop());
                        if(_loc2_ || _loc1_)
                        {
                           §§push(§§pop());
                           if(_loc2_ || _loc3_)
                           {
                              if(§§pop())
                              {
                                 if(_loc2_ || _loc2_)
                                 {
                                    §§pop();
                                 }
                              }
                           }
                           addr281:
                           _loc1_ = §§pop();
                           §§pop().visible = §§pop();
                           §§pop().includeInLayout = _loc1_;
                        }
                        addr280:
                        §§goto(addr281);
                        §§push(§§pop());
                     }
                     §§goto(addr280);
                     §§push(§§pop());
                  }
                  §§push(§§pop().isExternalPaymentPack);
                  if(_loc2_)
                  {
                     §§goto(addr279);
                  }
                  §§goto(addr280);
               }
               §§goto(addr276);
               §§push(this._data);
            }
            addr286:
            return;
         }
         §§goto(addr153);
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            super.data = param1;
            if(_loc2_)
            {
               §§push(param1 is RentCollectorVo);
               if(!(_loc3_ && Boolean(param1)))
               {
                  if(§§pop())
                  {
                     if(_loc2_ || _loc3_)
                     {
                     }
                     addr82:
                     invalidateProperties();
                  }
               }
               addr62:
               if(§§pop())
               {
                  if(!_loc3_)
                  {
                     this._data = param1 as RentCollectorVo;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr82);
                  }
                  this._isDirty = true;
                  if(_loc2_ || _loc2_)
                  {
                     §§goto(addr82);
                  }
               }
            }
            §§goto(addr62);
            §§push(RandomUtilities.isUnEqual(param1,this._data));
         }
      }
      
      public function get assistConfigId() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this._data);
            if(!(_loc2_ && _loc2_))
            {
               if(§§pop())
               {
                  if(_loc2_ && _loc1_)
                  {
                  }
               }
               return -1;
            }
            §§goto(addr46);
         }
         addr46:
         this._data;
         return §§pop().assistConfigId;
      }
      
      public function get externalPackKey() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this._data);
            if(_loc2_)
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     §§push(this._data);
                  }
               }
            }
            return §§pop().externalPackKey;
         }
         return "";
      }
      
      private function handleRollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this.headerBG.dynaBmpSourceName = "header_bg_over";
         }
      }
      
      private function handleRollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.headerBG.dynaBmpSourceName = "header_bg_normal";
         }
      }
      
      private function handlePurchaseClicked(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(this.purchaseButton.showPlus)
            {
               if(_loc2_)
               {
                  dispatchEvent(new Event(EVENT_TREASURY,true,true));
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
            }
            else
            {
               dispatchEvent(new Event(EVENT_PURCHASE,true,true));
            }
            §§goto(addr50);
         }
         addr50:
      }
      
      private function handlePaymentClicked(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            dispatchEvent(new Event(EVENT_PAYMENT,true,true));
         }
      }
      
      private function handlePaymentBtnOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.purchaseButton.visible = false;
            if(_loc2_ || Boolean(param1))
            {
               this.paymentHoverLabel.visible = true;
            }
         }
      }
      
      private function handlePaymentBtnOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this.purchaseButton.visible = true;
            if(_loc2_)
            {
            }
            §§goto(addr30);
         }
         this.paymentHoverLabel.visible = false;
         addr30:
      }
      
      private function _RentCollectorOffersItemRenderer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._RentCollectorOffersItemRenderer_BriskImageDynaLib1_i(),this._RentCollectorOffersItemRenderer_VGroup1_c()];
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr70);
               }
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
            }
         }
         addr70:
         return _loc1_;
      }
      
      private function _RentCollectorOffersItemRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_rentCollector";
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr51);
         }
         _loc1_.dynaBmpSourceName = "collector_bg_44";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.id = "background";
            if(_loc2_)
            {
               §§goto(addr51);
            }
            §§goto(addr68);
         }
         addr51:
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr68:
               _loc1_.document = this;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr89);
            }
         }
         this.background = _loc1_;
         if(_loc2_)
         {
            BindingManager.executeBindings(this,"background",this.background);
         }
         addr89:
         return _loc1_;
      }
      
      private function _RentCollectorOffersItemRenderer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  addr112:
                  _loc1_.document = this;
               }
               _loc1_.top = 8;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.gap = 0;
                  if(!_loc3_)
                  {
                     _loc1_.mxmlContent = [this._RentCollectorOffersItemRenderer_Group2_c(),this._RentCollectorOffersItemRenderer_Group3_c(),this._RentCollectorOffersItemRenderer_BriskImageDynaLib4_i(),this._RentCollectorOffersItemRenderer_Group4_c(),this._RentCollectorOffersItemRenderer_HGroup1_c(),this._RentCollectorOffersItemRenderer_Group5_c(),this._RentCollectorOffersItemRenderer_Group6_c()];
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr112);
               }
            }
         }
         return _loc1_;
      }
      
      private function _RentCollectorOffersItemRenderer_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc3_)
         {
            _loc1_.height = 32;
            if(_loc2_)
            {
               _loc1_.width = 170;
               if(_loc3_)
               {
               }
            }
            §§goto(addr59);
         }
         _loc1_.mxmlContent = [this._RentCollectorOffersItemRenderer_BriskImageDynaLib2_i(),this._RentCollectorOffersItemRenderer_LocaLabel1_i(),this._RentCollectorOffersItemRenderer_BriskImageDynaLib3_i()];
         if(!_loc3_)
         {
            addr59:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  addr69:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _RentCollectorOffersItemRenderer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_rentCollector";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "header_bg_normal";
               if(_loc3_)
               {
               }
               §§goto(addr68);
            }
            addr63:
            this.headerBG = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr68);
         }
         _loc1_.id = "headerBG";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr68);
            }
            §§goto(addr63);
         }
         addr68:
         BindingManager.executeBindings(this,"headerBG",this.headerBG);
         return _loc1_;
      }
      
      private function _RentCollectorOffersItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.styleName = "progressBarLabel";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentWidth = 90;
               if(!_loc3_)
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc3_ && _loc2_)
                     {
                     }
                     addr76:
                     _loc1_.id = "header";
                     if(_loc2_ || _loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(!_loc3_)
                           {
                              _loc1_.document = this;
                              if(_loc3_)
                              {
                              }
                           }
                        }
                     }
                  }
                  this.header = _loc1_;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr119);
               }
               BindingManager.executeBindings(this,"header",this.header);
               §§goto(addr119);
            }
         }
         _loc1_.verticalCenter = 0;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr76);
         }
         addr119:
         return _loc1_;
      }
      
      private function _RentCollectorOffersItemRenderer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "upsell_medium";
               if(_loc3_ && _loc3_)
               {
               }
               addr61:
               _loc1_.left = -14;
               if(_loc2_)
               {
                  addr66:
                  _loc1_.top = -8;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.id = "saleBadge";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr119);
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr119);
                  }
                  §§goto(addr113);
               }
            }
            this.saleBadge = _loc1_;
            if(_loc2_ || _loc3_)
            {
               addr113:
               BindingManager.executeBindings(this,"saleBadge",this.saleBadge);
               §§goto(addr119);
            }
            addr119:
            return _loc1_;
         }
         _loc1_.includeInLayout = false;
         if(!_loc3_)
         {
            _loc1_.visible = false;
            if(_loc2_ || _loc3_)
            {
               §§goto(addr61);
            }
         }
         §§goto(addr66);
      }
      
      private function _RentCollectorOffersItemRenderer_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.height = 8;
            if(!(_loc3_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _RentCollectorOffersItemRenderer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_rentCollector";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "rentCollector_big_44";
               if(!_loc3_)
               {
                  _loc1_.id = "assistantIcon";
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
            }
            §§goto(addr99);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.document = this;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr99);
            }
            §§goto(addr93);
         }
         this.assistantIcon = _loc1_;
         if(!(_loc3_ && _loc2_))
         {
            addr93:
            BindingManager.executeBindings(this,"assistantIcon",this.assistantIcon);
            §§goto(addr99);
         }
         addr99:
         return _loc1_;
      }
      
      private function _RentCollectorOffersItemRenderer_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 6;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _RentCollectorOffersItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.height = 42;
            if(_loc3_ || _loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_)
                  {
                  }
               }
            }
            _loc1_.horizontalAlign = "center";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.mxmlContent = [this._RentCollectorOffersItemRenderer_LocaLabel2_i()];
               if(_loc3_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr94);
         }
         _loc1_.document = this;
         addr94:
         return _loc1_;
      }
      
      private function _RentCollectorOffersItemRenderer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.styleName = "twelveDarkCenter";
            if(_loc3_ || _loc2_)
            {
               _loc1_.percentWidth = 80;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.maxDisplayedLines = 3;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.setStyle("fontSize",11);
                     if(_loc3_)
                     {
                        _loc1_.id = "flavourLabel";
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               addr100:
               this.flavourLabel = _loc1_;
               if(_loc3_ || _loc2_)
               {
                  BindingManager.executeBindings(this,"flavourLabel",this.flavourLabel);
               }
               §§goto(addr116);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
               }
               addr116:
               return _loc1_;
            }
            §§goto(addr100);
         }
         _loc1_.document = this;
         if(_loc3_ || _loc2_)
         {
         }
         §§goto(addr100);
      }
      
      private function _RentCollectorOffersItemRenderer_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.height = 6;
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr45);
            }
         }
         _loc1_.document = this;
         addr45:
         return _loc1_;
      }
      
      private function _RentCollectorOffersItemRenderer_Group6_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.height = 40;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.width = 160;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._RentCollectorOffersItemRenderer_HGroup2_c(),this._RentCollectorOffersItemRenderer_HGroup3_c()];
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _RentCollectorOffersItemRenderer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.width = 116;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.horizontalAlign = "center";
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.verticalAlign = "middle";
                     if(_loc3_)
                     {
                     }
                  }
                  addr70:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               addr75:
               _loc1_.document = this;
            }
            _loc1_.mxmlContent = [this._RentCollectorOffersItemRenderer_LocaLabel3_i()];
            if(_loc2_)
            {
               §§goto(addr70);
            }
            §§goto(addr75);
         }
         return _loc1_;
      }
      
      private function _RentCollectorOffersItemRenderer_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "tenBlueCenter";
            if(_loc3_ || _loc2_)
            {
               _loc1_.maxDisplayedLines = 3;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc2_)
                  {
                     _loc1_.visible = false;
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     §§goto(addr104);
                  }
               }
               _loc1_.id = "paymentHoverLabel";
               if(_loc3_)
               {
               }
               §§goto(addr104);
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.document = this;
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr104);
            }
         }
         this.paymentHoverLabel = _loc1_;
         if(!_loc2_)
         {
            §§goto(addr104);
         }
         addr104:
         BindingManager.executeBindings(this,"paymentHoverLabel",this.paymentHoverLabel);
         return _loc1_;
      }
      
      private function _RentCollectorOffersItemRenderer_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  _loc1_.gap = 2;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  addr107:
                  _loc1_.document = this;
                  §§goto(addr110);
               }
            }
            _loc1_.mxmlContent = [this._RentCollectorOffersItemRenderer_MultistateButton1_i(),this._RentCollectorOffersItemRenderer_Group7_i()];
            if(_loc2_)
            {
            }
            addr110:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr107);
            }
         }
         §§goto(addr107);
      }
      
      private function _RentCollectorOffersItemRenderer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.libNameRight = "gui_resources_icons";
            if(_loc3_)
            {
            }
            §§goto(addr51);
         }
         _loc1_.imageNameRight = "dd_button_icon";
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               addr51:
               _loc1_.useConfirmation = true;
               if(_loc2_)
               {
                  _loc1_.addEventListener("click",this.__purchaseButton_click);
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.id = "purchaseButton";
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(!(_loc3_ && _loc2_))
                           {
                              addr90:
                              _loc1_.document = this;
                              if(_loc2_)
                              {
                              }
                              §§goto(addr106);
                           }
                        }
                     }
                     §§goto(addr100);
                  }
               }
               this.purchaseButton = _loc1_;
               if(_loc2_)
               {
                  addr100:
                  BindingManager.executeBindings(this,"purchaseButton",this.purchaseButton);
                  §§goto(addr106);
               }
               addr106:
               return _loc1_;
            }
         }
         §§goto(addr90);
      }
      
      public function __purchaseButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.handlePurchaseClicked(param1);
         }
      }
      
      private function _RentCollectorOffersItemRenderer_Group7_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.width = 40;
            if(!_loc3_)
            {
               _loc1_.height = 40;
               if(_loc3_)
               {
               }
               addr47:
               _loc1_.id = "paymentButtonGroup";
               if(_loc2_)
               {
                  addr52:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  this.paymentButtonGroup = _loc1_;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               BindingManager.executeBindings(this,"paymentButtonGroup",this.paymentButtonGroup);
            }
            _loc1_.mxmlContent = [this._RentCollectorOffersItemRenderer_MultistateButton2_i(),this._RentCollectorOffersItemRenderer_BriskImageDynaLib5_i(),this._RentCollectorOffersItemRenderer_BriskImageDynaLib6_i()];
            if(_loc2_)
            {
               §§goto(addr47);
            }
            §§goto(addr52);
         }
         return _loc1_;
      }
      
      private function _RentCollectorOffersItemRenderer_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_ || _loc2_)
         {
            _loc1_.libNameLeft = "gui_popups_rentCollector";
            if(_loc3_ || _loc2_)
            {
               _loc1_.imageNameLeft = "button_icon_treasury";
               if(_loc2_)
               {
               }
               §§goto(addr83);
            }
         }
         _loc1_.width = 40;
         if(!_loc2_)
         {
            _loc1_.addEventListener("rollOver",this.__paymentButton_rollOver);
            if(!_loc2_)
            {
               _loc1_.addEventListener("rollOut",this.__paymentButton_rollOut);
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.addEventListener("click",this.__paymentButton_click);
                  if(_loc3_ || _loc2_)
                  {
                     §§goto(addr83);
                  }
               }
            }
            §§goto(addr105);
         }
         addr83:
         _loc1_.id = "paymentButton";
         if(_loc3_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr105:
                  _loc1_.document = this;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr120:
                  BindingManager.executeBindings(this,"paymentButton",this.paymentButton);
               }
            }
            this.paymentButton = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr120);
            }
         }
         return _loc1_;
      }
      
      public function __paymentButton_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handlePaymentBtnOver(param1);
         }
      }
      
      public function __paymentButton_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this.handlePaymentBtnOut(param1);
         }
      }
      
      public function __paymentButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this.handlePaymentClicked(param1);
         }
      }
      
      private function _RentCollectorOffersItemRenderer_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.includeInLayout = false;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.visible = false;
               if(_loc2_)
               {
                  _loc1_.dynaLibName = "gui_popups_rentCollector";
                  if(_loc3_)
                  {
                  }
                  addr98:
                  this.paymentSparkle = _loc1_;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr114);
               }
               _loc1_.dynaBmpSourceName = "minibutton_sparkle_single";
               if(!_loc3_)
               {
                  _loc1_.left = -2;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.top = -4;
                     if(_loc2_)
                     {
                     }
                     addr76:
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                           addr81:
                           _loc1_.document = this;
                           if(_loc3_ && Boolean(_loc1_))
                           {
                           }
                        }
                        addr114:
                        return _loc1_;
                     }
                     §§goto(addr98);
                  }
                  _loc1_.id = "paymentSparkle";
                  if(_loc2_)
                  {
                     §§goto(addr76);
                  }
                  §§goto(addr81);
               }
            }
         }
         BindingManager.executeBindings(this,"paymentSparkle",this.paymentSparkle);
         §§goto(addr98);
      }
      
      private function _RentCollectorOffersItemRenderer_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "upsell_small";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.left = -6;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.top = -6;
                     if(!_loc3_)
                     {
                        _loc1_.includeInLayout = false;
                        if(_loc2_ || Boolean(this))
                        {
                           _loc1_.visible = false;
                           if(_loc3_)
                           {
                           }
                        }
                        _loc1_.id = "paymentSaleBadge";
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr103);
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr103);
            }
            _loc1_.document = this;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr103);
         }
         BindingManager.executeBindings(this,"paymentSaleBadge",this.paymentSaleBadge);
         addr103:
         this.paymentSaleBadge = _loc1_;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      public function ___RentCollectorOffersItemRenderer_ItemRenderer1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.handleCreationComplete(param1);
         }
      }
      
      public function ___RentCollectorOffersItemRenderer_ItemRenderer1_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleRollOver(param1);
         }
      }
      
      public function ___RentCollectorOffersItemRenderer_ItemRenderer1_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleRollOut(param1);
         }
      }
      
      private function _RentCollectorOffersItemRenderer_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc2_ && _loc1_))
         {
            §§pop().§§slot[1] = [];
            if(_loc3_ || _loc3_)
            {
               §§push(§§newactivation());
               if(_loc3_ || Boolean(this))
               {
               }
               addr71:
               return §§pop().§§slot[1];
               addr70:
            }
            addr69:
            §§goto(addr70);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(_loc3_)
         {
            §§pop()[0] = new Binding(this,function():Array
            {
               var _loc1_:* = [FilterUtils.createDropShadowTextFilter()];
               return _loc1_ == null || _loc1_ is Array || _loc1_ is Proxy ? _loc1_ : [_loc1_];
            },null,"header.filters");
            §§goto(addr69);
         }
         §§goto(addr71);
      }
      
      [Bindable(event="propertyChange")]
      public function get assistantIcon() : BriskImageDynaLib
      {
         return this._1670087799assistantIcon;
      }
      
      public function set assistantIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1670087799assistantIcon;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(param1))
               {
               }
            }
            §§goto(addr63);
         }
         this._1670087799assistantIcon = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"assistantIcon",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get background() : BriskImageDynaLib
      {
         return this._1332194002background;
      }
      
      public function set background(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1332194002background;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1332194002background = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(param1))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"background",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourLabel() : LocaLabel
      {
         return this._949820541flavourLabel;
      }
      
      public function set flavourLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._949820541flavourLabel;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._949820541flavourLabel = param1;
                  if(_loc3_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourLabel",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get header() : LocaLabel
      {
         return this._1221270899header;
      }
      
      public function set header(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1221270899header;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1221270899header = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"header",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get headerBG() : BriskImageDynaLib
      {
         return this._1115260014headerBG;
      }
      
      public function set headerBG(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1115260014headerBG;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerBG",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._1115260014headerBG = param1;
         if(_loc4_)
         {
            §§goto(addr49);
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get paymentButton() : MultistateButton
      {
         return this._945498328paymentButton;
      }
      
      public function set paymentButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._945498328paymentButton;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._945498328paymentButton = param1;
                  if(!(_loc3_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"paymentButton",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get paymentButtonGroup() : Group
      {
         return this._2131928199paymentButtonGroup;
      }
      
      public function set paymentButtonGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2131928199paymentButtonGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._2131928199paymentButtonGroup = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"paymentButtonGroup",_loc2_,param1));
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get paymentHoverLabel() : LocaLabel
      {
         return this._868554306paymentHoverLabel;
      }
      
      public function set paymentHoverLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._868554306paymentHoverLabel;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr68);
         }
         this._868554306paymentHoverLabel = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"paymentHoverLabel",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get paymentSaleBadge() : BriskImageDynaLib
      {
         return this._805360694paymentSaleBadge;
      }
      
      public function set paymentSaleBadge(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._805360694paymentSaleBadge;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     addr65:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"paymentSaleBadge",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._805360694paymentSaleBadge = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            §§goto(addr54);
         }
         §§goto(addr65);
      }
      
      [Bindable(event="propertyChange")]
      public function get paymentSparkle() : BriskImageDynaLib
      {
         return this._1287581744paymentSparkle;
      }
      
      public function set paymentSparkle(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1287581744paymentSparkle;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1287581744paymentSparkle = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"paymentSparkle",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     §§goto(addr59);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get purchaseButton() : MultistateButton
      {
         return this._1082037139purchaseButton;
      }
      
      public function set purchaseButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1082037139purchaseButton;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1082037139purchaseButton = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"purchaseButton",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get saleBadge() : BriskImageDynaLib
      {
         return this._128319588saleBadge;
      }
      
      public function set saleBadge(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._128319588saleBadge;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._128319588saleBadge = param1;
                  if(!(_loc4_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"saleBadge",_loc2_,param1));
            }
         }
      }
   }
}

