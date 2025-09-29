package net.bigpoint.cityrama.view.playfieldItemInventory.ui.components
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
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   
   use namespace mx_internal;
   
   public class PurchaseSlotButton extends Group implements IBindingClient
   {
      public static const PURCHASE_BTN_CLICKED:String = "PURCHASE_BTN_CLICKED";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         PURCHASE_BTN_CLICKED = "PURCHASE_BTN_CLICKED";
      }
      
      private var _1501304571plusGroup:HGroup;
      
      private var _1082037139purchaseButton:MultistateButton;
      
      private var _1870554669smallPlusButton:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function PurchaseSlotButton()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(!_loc3_)
         {
            §§push(null);
            if(_loc4_ || _loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc4_)
               {
                  §§push(§§newactivation());
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§pop().§§slot[5]["init"](null);
                  addr142:
                  if(!_loc3_)
                  {
                     addr161:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return PurchaseSlotButton[param1];
                     },bindings,watchers);
                     if(_loc4_)
                     {
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(_loc4_)
                        {
                        }
                     }
                     addr263:
                     loop0:
                     while(true)
                     {
                        §§push(§§newactivation());
                        loop1:
                        while(true)
                        {
                           §§push(§§pop().§§slot[4]);
                           while(true)
                           {
                              §§push(§§newactivation());
                              while(true)
                              {
                                 if(§§pop() < §§pop().§§slot[1].length)
                                 {
                                    Binding(bindings[i]).execute();
                                    if(!(_loc4_ || _loc1_))
                                    {
                                       continue loop0;
                                    }
                                    §§push(§§newactivation());
                                    if(!(_loc4_ || _loc1_))
                                    {
                                       continue loop1;
                                    }
                                    §§push(§§pop().§§slot[4]);
                                    if(_loc3_)
                                    {
                                       break;
                                    }
                                    §§push(uint(§§pop() + 1));
                                    if(_loc3_)
                                    {
                                       break;
                                    }
                                    §§push(§§newactivation());
                                    if(!_loc4_)
                                    {
                                       continue;
                                    }
                                    §§pop().§§slot[4] = §§pop();
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       continue loop0;
                                    }
                                 }
                                 return;
                              }
                           }
                        }
                     }
                  }
                  mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                  if(_loc4_)
                  {
                     this.width = 61;
                     if(_loc4_)
                     {
                        this.height = 33;
                        if(_loc3_ && _loc2_)
                        {
                        }
                        addr235:
                        this.addEventListener("mouseOver",this.___PurchaseSlotButton_Group1_mouseOver);
                        if(_loc4_ || Boolean(this))
                        {
                        }
                        i = 0;
                     }
                     addr221:
                     this.mxmlContent = [this._PurchaseSlotButton_MultistateButton1_i(),this._PurchaseSlotButton_HGroup1_i()];
                     if(_loc4_ || _loc2_)
                     {
                        §§goto(addr235);
                     }
                  }
                  §§goto(addr263);
               }
               addr247:
               this.addEventListener("mouseOut",this.___PurchaseSlotButton_Group1_mouseOut);
               if(!(_loc3_ && _loc1_))
               {
                  §§goto(addr235);
               }
               §§goto(addr263);
            }
            addr42:
            §§pop().§§slot[5] = §§pop();
            if(!_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!_loc3_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!(_loc3_ && Boolean(this)))
                        {
                           super();
                           if(_loc4_ || _loc2_)
                           {
                           }
                           addr114:
                           if(_watcherSetupUtil == null)
                           {
                              if(_loc4_)
                              {
                                 §§push(§§newactivation());
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_playfieldItemInventory_ui_components_PurchaseSlotButtonWatcherSetupUtil");
                                    if(_loc4_ || _loc2_)
                                    {
                                    }
                                    §§goto(addr263);
                                 }
                                 §§goto(addr235);
                              }
                              addr139:
                              §§push(§§newactivation());
                              if(!_loc3_)
                              {
                                 §§goto(addr142);
                              }
                              §§goto(addr235);
                           }
                        }
                        §§goto(addr247);
                     }
                     mx_internal::_document = this;
                     if(_loc4_)
                     {
                     }
                     addr98:
                     §§push(§§newactivation());
                     if(_loc4_)
                     {
                        §§pop().§§slot[2] = [];
                        if(!_loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc3_)
                           {
                           }
                           §§goto(addr142);
                        }
                        §§goto(addr139);
                     }
                     §§pop().§§slot[3] = this;
                     if(!_loc3_)
                     {
                        §§goto(addr114);
                     }
                     §§goto(addr221);
                  }
               }
               §§goto(addr161);
            }
            §§push(§§newactivation());
            if(_loc4_)
            {
               §§pop().§§slot[1] = this._PurchaseSlotButton_bindingsSetup();
               if(_loc4_)
               {
                  §§goto(addr98);
               }
               §§goto(addr247);
            }
            §§goto(addr142);
         }
         §§goto(addr42);
         §§push(null);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            PurchaseSlotButton._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     return;
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      public function set showPlus(param1:Boolean) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            this.plusGroup.includeInLayout = this.smallPlusButton.visible = param1;
            if(_loc4_ || param1)
            {
            }
            §§goto(addr45);
         }
         this.purchaseButton.showPlus = param1;
         addr45:
      }
      
      public function set price(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            §§push(this.purchaseButton);
            if(_loc2_ || Boolean(param1))
            {
               §§pop().priceToConfirm = param1;
               if(_loc2_)
               {
               }
               §§goto(addr46);
            }
            §§goto(addr42);
         }
         addr42:
         §§pop().label = LocaUtils.getThousendSeperatedNumber(param1);
         addr46:
         this.purchaseButton;
      }
      
      private function handleButtonClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            dispatchEvent(new Event(PURCHASE_BTN_CLICKED,true));
         }
      }
      
      private function handleMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(this.plusGroup.includeInLayout)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr25);
         }
         this.smallPlusButton.dynaBmpSourceName = "mini_plus_over";
         addr25:
      }
      
      private function handleMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            if(this.plusGroup.includeInLayout)
            {
               if(_loc3_ && Boolean(param1))
               {
               }
            }
            §§goto(addr42);
         }
         this.smallPlusButton.dynaBmpSourceName = "mini_plus";
         addr42:
      }
      
      private function _PurchaseSlotButton_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.styleName = "mediumSkinPurchase";
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(!_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(!_loc3_)
                  {
                     _loc1_.libNameLeft = "gui_resources_icons";
                     if(!_loc3_)
                     {
                        _loc1_.imageNameLeft = "rc_icon_small";
                        if(_loc2_)
                        {
                        }
                        addr105:
                        BindingManager.executeBindings(this,"purchaseButton",this.purchaseButton);
                     }
                     addr73:
                     _loc1_.id = "purchaseButton";
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                              _loc1_.document = this;
                              if(_loc2_)
                              {
                              }
                              §§goto(addr105);
                           }
                        }
                        addr95:
                        this.purchaseButton = _loc1_;
                        if(!(_loc3_ && _loc2_))
                        {
                           §§goto(addr105);
                        }
                     }
                  }
               }
               _loc1_.useConfirmation = true;
               if(!_loc3_)
               {
                  _loc1_.addEventListener("click",this.__purchaseButton_click);
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr95);
               }
               §§goto(addr73);
            }
         }
         return _loc1_;
      }
      
      public function __purchaseButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleButtonClick(param1);
         }
      }
      
      private function _PurchaseSlotButton_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || _loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
                  _loc1_.right = -6;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.top = -6;
                     if(_loc3_)
                     {
                     }
                  }
                  addr115:
                  _loc1_.document = this;
                  if(!_loc3_)
                  {
                     §§goto(addr120);
                  }
               }
               _loc1_.includeInLayout = true;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr93);
            }
            _loc1_.visible = true;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.mxmlContent = [this._PurchaseSlotButton_BriskImageDynaLib1_i()];
               if(!(_loc3_ && Boolean(this)))
               {
                  addr93:
                  _loc1_.id = "plusGroup";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                           §§goto(addr115);
                        }
                     }
                  }
                  §§goto(addr120);
               }
            }
            §§goto(addr115);
         }
         BindingManager.executeBindings(this,"plusGroup",this.plusGroup);
         addr120:
         this.plusGroup = _loc1_;
         if(_loc2_ || _loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _PurchaseSlotButton_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "mini_plus";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.id = "smallPlusButton";
                  if(_loc3_)
                  {
                  }
                  addr64:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  addr79:
                  BindingManager.executeBindings(this,"smallPlusButton",this.smallPlusButton);
               }
               addr69:
               this.smallPlusButton = _loc1_;
               if(_loc3_ || Boolean(_loc1_))
               {
                  §§goto(addr79);
               }
            }
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
            }
            §§goto(addr64);
         }
         §§goto(addr69);
      }
      
      public function ___PurchaseSlotButton_Group1_mouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleMouseOver(param1);
         }
      }
      
      public function ___PurchaseSlotButton_Group1_mouseOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.handleMouseOut(param1);
         }
      }
      
      private function _PurchaseSlotButton_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc3_ && _loc2_))
         {
            §§pop().§§slot[1] = [];
            if(_loc2_ || _loc1_)
            {
               §§push(§§newactivation());
               if(_loc2_ || _loc2_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc2_)
                  {
                     §§pop()[0] = new Binding(this,function():Boolean
                     {
                        return this.enabled;
                     },null,"purchaseButton.enabled");
                  }
                  §§goto(addr70);
               }
            }
            §§push(§§newactivation());
         }
         addr70:
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get plusGroup() : HGroup
      {
         return this._1501304571plusGroup;
      }
      
      public function set plusGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1501304571plusGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1501304571plusGroup = param1;
                  if(_loc4_)
                  {
                  }
                  addr42:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"plusGroup",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     §§goto(addr42);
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         this._1082037139purchaseButton = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"purchaseButton",_loc2_,param1));
               }
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get smallPlusButton() : BriskImageDynaLib
      {
         return this._1870554669smallPlusButton;
      }
      
      public function set smallPlusButton(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1870554669smallPlusButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1870554669smallPlusButton = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"smallPlusButton",_loc2_,param1));
         addr68:
      }
   }
}

