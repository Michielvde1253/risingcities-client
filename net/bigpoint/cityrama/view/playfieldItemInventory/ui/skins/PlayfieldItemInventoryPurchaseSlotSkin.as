package net.bigpoint.cityrama.view.playfieldItemInventory.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.playfieldItemInventory.ui.components.PlayfieldItemInventorySlotComponent;
   import net.bigpoint.cityrama.view.playfieldItemInventory.ui.components.PurchaseSlotButton;
   import spark.skins.SparkSkin;
   
   public class PlayfieldItemInventoryPurchaseSlotSkin extends SparkSkin implements IStateClient2
   {
      private var _1391742627lockedIcon:BriskImageDynaLib;
      
      private var _633230747purchaseBtn:PurchaseSlotButton;
      
      private var _899454237slotBg:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:PlayfieldItemInventorySlotComponent;
      
      public function PlayfieldItemInventoryPurchaseSlotSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(_loc1_ || _loc2_)
               {
                  this.minHeight = 87;
                  if(_loc1_ || _loc1_)
                  {
                     this.minWidth = 82;
                     if(!_loc2_)
                     {
                        this.mxmlContent = [this._PlayfieldItemInventoryPurchaseSlotSkin_BriskImageDynaLib1_i(),this._PlayfieldItemInventoryPurchaseSlotSkin_PurchaseSlotButton1_i(),this._PlayfieldItemInventoryPurchaseSlotSkin_BriskImageDynaLib2_i()];
                        if(_loc1_)
                        {
                        }
                     }
                  }
               }
            }
            this.currentState = "normal";
            if(_loc1_ || _loc1_)
            {
            }
            §§goto(addr112);
         }
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"over",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         })];
         addr112:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || _loc2_)
                  {
                     return;
                  }
               }
            }
         }
         this.__moduleFactoryInitialized = true;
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
      
      override public function setCurrentState(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || param2)
         {
            §§push(param1);
            if(_loc3_)
            {
               addr63:
               §§push("normal");
               if(_loc3_)
               {
                  §§push(§§pop() == §§pop());
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§push(!§§pop());
                     if(_loc3_ || Boolean(this))
                     {
                        if(§§pop())
                        {
                           if(_loc3_ || _loc3_)
                           {
                              §§pop();
                              §§goto(addr82);
                           }
                        }
                     }
                     addr79:
                     if(§§pop())
                     {
                        if(!_loc4_)
                        {
                           addr82:
                           if(_loc3_)
                           {
                              §§push(param1);
                           }
                           return;
                        }
                     }
                     else
                     {
                        super.setCurrentState(param1,param2);
                     }
                  }
                  addr78:
                  §§goto(addr79);
                  §§push(!§§pop());
               }
               §§push(§§pop() == §§pop());
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr78);
               }
               §§goto(addr79);
            }
            §§goto(addr63);
            §§push("over");
         }
      }
      
      private function _PlayfieldItemInventoryPurchaseSlotSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.top = 5;
               if(_loc2_)
               {
                  _loc1_.dynaLibName = "gui_ui_inventory";
                  if(!_loc3_)
                  {
                     _loc1_.dynaBmpSourceName = "slot_bg_dark";
                     if(!(_loc3_ && _loc3_))
                     {
                        _loc1_.id = "slotBg";
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr93);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr88);
         }
         _loc1_.document = this;
         if(!(_loc3_ && Boolean(this)))
         {
            addr88:
            this.slotBg = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr93);
         }
         addr93:
         BindingManager.executeBindings(this,"slotBg",this.slotBg);
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryPurchaseSlotSkin_PurchaseSlotButton1_i() : PurchaseSlotButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PurchaseSlotButton = new PurchaseSlotButton();
         if(!_loc3_)
         {
            _loc1_.top = 40;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.id = "purchaseBtn";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  §§goto(addr94);
               }
               addr78:
               this.purchaseBtn = _loc1_;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr94);
            }
            BindingManager.executeBindings(this,"purchaseBtn",this.purchaseBtn);
            §§goto(addr94);
         }
         _loc1_.document = this;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr78);
         }
         addr94:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryPurchaseSlotSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "icon_slot_locked";
               if(!_loc2_)
               {
                  _loc1_.left = 0;
                  if(!_loc2_)
                  {
                     _loc1_.top = 0;
                     if(_loc3_ || _loc3_)
                     {
                     }
                     §§goto(addr89);
                  }
               }
               _loc1_.id = "lockedIcon";
               if(_loc3_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr89);
            }
         }
         this.lockedIcon = _loc1_;
         if(_loc3_)
         {
            §§goto(addr89);
         }
         addr89:
         BindingManager.executeBindings(this,"lockedIcon",this.lockedIcon);
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get lockedIcon() : BriskImageDynaLib
      {
         return this._1391742627lockedIcon;
      }
      
      public function set lockedIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1391742627lockedIcon;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1391742627lockedIcon = param1;
                  if(_loc3_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"lockedIcon",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get purchaseBtn() : PurchaseSlotButton
      {
         return this._633230747purchaseBtn;
      }
      
      public function set purchaseBtn(param1:PurchaseSlotButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._633230747purchaseBtn;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"purchaseBtn",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._633230747purchaseBtn = param1;
         if(!(_loc3_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  §§goto(addr60);
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get slotBg() : BriskImageDynaLib
      {
         return this._899454237slotBg;
      }
      
      public function set slotBg(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._899454237slotBg;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._899454237slotBg = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slotBg",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : PlayfieldItemInventorySlotComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:PlayfieldItemInventorySlotComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._213507019hostComponent = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
      }
   }
}

