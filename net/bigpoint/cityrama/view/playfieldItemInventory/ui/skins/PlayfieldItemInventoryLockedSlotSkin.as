package net.bigpoint.cityrama.view.playfieldItemInventory.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.playfieldItemInventory.ui.components.PlayfieldItemInventorySlotComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class PlayfieldItemInventoryLockedSlotSkin extends SparkSkin implements IStateClient2
   {
      private var _1233113849amountGroup:HGroup;
      
      private var _922505399improvementGroup:HGroup;
      
      private var _911601987improvementSlot1:BriskImageDynaLib;
      
      private var _911601986improvementSlot2:BriskImageDynaLib;
      
      private var _911601985improvementSlot3:BriskImageDynaLib;
      
      private var _1376040855itemAmountLabel:LocaLabel;
      
      private var _1295462561itemBackground:BriskImageDynaLib;
      
      private var _2116181862itemGfx:BriskImageDynaLib;
      
      private var _1391742627lockedIcon:BriskImageDynaLib;
      
      private var _899454237slotBg:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:PlayfieldItemInventorySlotComponent;
      
      public function PlayfieldItemInventoryLockedSlotSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
               }
               §§goto(addr104);
            }
            §§goto(addr33);
         }
         this.minHeight = 87;
         if(!_loc2_)
         {
            addr33:
            this.minWidth = 82;
            if(_loc1_ || Boolean(this))
            {
               this.mxmlContent = [this._PlayfieldItemInventoryLockedSlotSkin_BriskImageDynaLib1_i(),this._PlayfieldItemInventoryLockedSlotSkin_Group1_c(),this._PlayfieldItemInventoryLockedSlotSkin_BriskImageDynaLib7_i(),this._PlayfieldItemInventoryLockedSlotSkin_VGroup1_c(),this._PlayfieldItemInventoryLockedSlotSkin_BriskImageDynaLib9_i()];
               if(_loc1_)
               {
                  addr65:
                  this.currentState = "disabled";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr104);
               }
            }
            states = [new State({
               "name":"disabled",
               "overrides":[]
            }),new State({
               "name":"over",
               "overrides":[new SetProperty().initializeFromObject({
                  "target":"slotBg",
                  "name":"dynaBmpSourceName",
                  "value":"slot_bg_red"
               })]
            })];
            addr104:
            return;
         }
         §§goto(addr65);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                     return;
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      override public function setCurrentState(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            if(param1 != "over")
            {
               if(_loc4_)
               {
               }
               §§goto(addr40);
            }
            §§goto(addr36);
         }
         param1 = "disabled";
         if(_loc3_ || Boolean(this))
         {
            addr36:
            super.setCurrentState(param1,false);
            §§goto(addr40);
         }
         addr40:
      }
      
      private function _PlayfieldItemInventoryLockedSlotSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.top = 5;
               if(!_loc3_)
               {
                  _loc1_.dynaLibName = "gui_ui_inventory";
                  if(_loc3_ && _loc2_)
                  {
                  }
                  addr61:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr94);
                  }
                  §§goto(addr83);
               }
               _loc1_.document = this;
               if(!(_loc3_ && _loc2_))
               {
                  addr83:
                  this.slotBg = _loc1_;
                  if(_loc2_)
                  {
                     addr88:
                     BindingManager.executeBindings(this,"slotBg",this.slotBg);
                  }
                  addr94:
                  return _loc1_;
               }
               §§goto(addr88);
            }
         }
         _loc1_.dynaBmpSourceName = "item_master_bg_normal";
         if(_loc2_)
         {
            _loc1_.id = "slotBg";
            if(_loc2_)
            {
               §§goto(addr61);
            }
            §§goto(addr88);
         }
         §§goto(addr61);
      }
      
      private function _PlayfieldItemInventoryLockedSlotSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.bottom = 0;
            if(!_loc2_)
            {
               _loc1_.height = 22;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr57);
            }
            _loc1_.horizontalCenter = 0;
            if(!(_loc2_ && _loc2_))
            {
               addr57:
               _loc1_.top = 68;
               if(!_loc2_)
               {
                  _loc1_.alpha = 0.5;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr90);
            }
            §§goto(addr100);
         }
         _loc1_.mxmlContent = [this._PlayfieldItemInventoryLockedSlotSkin_BriskImageDynaLib2_c(),this._PlayfieldItemInventoryLockedSlotSkin_HGroup1_i(),this._PlayfieldItemInventoryLockedSlotSkin_HGroup2_i()];
         if(_loc3_ || Boolean(_loc1_))
         {
            addr90:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  addr100:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr100);
      }
      
      private function _PlayfieldItemInventoryLockedSlotSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.height = 22;
            if(_loc2_)
            {
               _loc1_.width = 59;
               if(_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_)
                  {
                     _loc1_.dynaLibName = "gui_ui_inventory";
                     if(_loc2_)
                     {
                        _loc1_.dynaBmpSourceName = "building_postit";
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr76);
            }
            §§goto(addr73);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               addr73:
               _loc1_.document = this;
               §§goto(addr76);
            }
         }
         addr76:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryLockedSlotSkin_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.top = 4;
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.gap = 2;
                     if(_loc3_)
                     {
                        _loc1_.visible = false;
                        if(!_loc2_)
                        {
                           _loc1_.mxmlContent = [this._PlayfieldItemInventoryLockedSlotSkin_BriskImageDynaLib3_i(),this._PlayfieldItemInventoryLockedSlotSkin_BriskImageDynaLib4_i(),this._PlayfieldItemInventoryLockedSlotSkin_BriskImageDynaLib5_i()];
                           if(!_loc2_)
                           {
                              _loc1_.id = "improvementGroup";
                              if(_loc3_ || Boolean(_loc1_))
                              {
                                 if(!_loc1_.document)
                                 {
                                    if(_loc2_)
                                    {
                                    }
                                 }
                              }
                           }
                           §§goto(addr105);
                        }
                     }
                  }
               }
            }
            _loc1_.document = this;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr105);
         }
         BindingManager.executeBindings(this,"improvementGroup",this.improvementGroup);
         addr105:
         this.improvementGroup = _loc1_;
         if(_loc3_ || _loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryLockedSlotSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.height = 15;
            if(_loc3_)
            {
               _loc1_.width = 15;
               if(_loc3_)
               {
                  _loc1_.dynaLibName = "gui_ui_inventory";
                  if(_loc3_)
                  {
                     _loc1_.dynaBmpSourceName = "hip_locked";
                     if(_loc3_)
                     {
                        _loc1_.id = "improvementSlot1";
                        if(_loc3_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc2_ && Boolean(this))
                              {
                              }
                           }
                        }
                     }
                     §§goto(addr95);
                  }
                  addr84:
                  this.improvementSlot1 = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr95);
               }
               BindingManager.executeBindings(this,"improvementSlot1",this.improvementSlot1);
               §§goto(addr95);
            }
         }
         _loc1_.document = this;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr84);
         }
         addr95:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryLockedSlotSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.height = 15;
            if(_loc3_)
            {
               _loc1_.width = 15;
               if(!_loc2_)
               {
                  _loc1_.dynaLibName = "gui_ui_inventory";
                  if(_loc3_)
                  {
                     _loc1_.dynaBmpSourceName = "hip_locked";
                     if(!_loc2_)
                     {
                        _loc1_.id = "improvementSlot2";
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
                     §§goto(addr85);
                  }
               }
               §§goto(addr74);
            }
         }
         _loc1_.document = this;
         if(!(_loc2_ && _loc3_))
         {
            addr74:
            this.improvementSlot2 = _loc1_;
            if(!_loc2_)
            {
               BindingManager.executeBindings(this,"improvementSlot2",this.improvementSlot2);
            }
            §§goto(addr85);
         }
         addr85:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryLockedSlotSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.height = 15;
            if(!_loc2_)
            {
               _loc1_.width = 15;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               addr94:
               this.improvementSlot3 = _loc1_;
               if(!(_loc2_ && Boolean(this)))
               {
                  BindingManager.executeBindings(this,"improvementSlot3",this.improvementSlot3);
               }
               §§goto(addr110);
            }
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "hip_locked";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.id = "improvementSlot3";
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               addr110:
               return _loc1_;
            }
            addr89:
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr94);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr89);
            }
         }
         §§goto(addr94);
      }
      
      private function _PlayfieldItemInventoryLockedSlotSkin_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  _loc1_.top = 4;
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.visible = false;
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.mxmlContent = [this._PlayfieldItemInventoryLockedSlotSkin_BriskImageDynaLib6_c(),this._PlayfieldItemInventoryLockedSlotSkin_LocaLabel1_i()];
                        if(!_loc3_)
                        {
                           _loc1_.id = "amountGroup";
                           if(_loc2_ || Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
               }
               addr102:
               this.amountGroup = _loc1_;
               if(_loc2_)
               {
                  addr107:
                  BindingManager.executeBindings(this,"amountGroup",this.amountGroup);
               }
               §§goto(addr113);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               addr113:
               return _loc1_;
            }
            §§goto(addr102);
         }
         _loc1_.document = this;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr102);
         }
         §§goto(addr107);
      }
      
      private function _PlayfieldItemInventoryLockedSlotSkin_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.height = 14;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.width = 15;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.dynaLibName = "gui_ui_inventory";
                  if(_loc3_ || _loc2_)
                  {
                  }
                  addr69:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
               _loc1_.dynaBmpSourceName = "amount_icon_mini";
               if(_loc3_)
               {
                  §§goto(addr69);
               }
            }
            §§goto(addr82);
         }
         _loc1_.document = this;
         addr82:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryLockedSlotSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.text = "1";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.styleName = "improvementAmount";
               if(!_loc3_)
               {
                  _loc1_.setStyle("paddingTop",3);
                  if(!_loc3_)
                  {
                     _loc1_.id = "itemAmountLabel";
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     addr69:
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr69);
                  }
                  §§goto(addr90);
               }
            }
            §§goto(addr84);
         }
         this.itemAmountLabel = _loc1_;
         if(_loc2_ || _loc2_)
         {
            addr84:
            BindingManager.executeBindings(this,"itemAmountLabel",this.itemAmountLabel);
            §§goto(addr90);
         }
         addr90:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryLockedSlotSkin_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.top = 8;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.dynaLibName = "gui_ui_inventory";
                  if(!_loc3_)
                  {
                     _loc1_.dynaBmpSourceName = "bg_playfieldItem_blue";
                     if(_loc2_ || _loc3_)
                     {
                     }
                     addr76:
                     _loc1_.id = "itemBackground";
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(!_loc3_)
                           {
                              addr93:
                              _loc1_.document = this;
                              if(_loc2_)
                              {
                              }
                           }
                        }
                     }
                  }
                  addr98:
                  this.itemBackground = _loc1_;
                  if(_loc2_)
                  {
                     BindingManager.executeBindings(this,"itemBackground",this.itemBackground);
                  }
               }
               _loc1_.width = 64;
               if(_loc2_)
               {
                  _loc1_.height = 63;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr98);
               }
               §§goto(addr93);
            }
            §§goto(addr109);
         }
         _loc1_.alpha = 0.5;
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr76);
         }
         addr109:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryLockedSlotSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.width = 64;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.height = 63;
               if(_loc3_)
               {
               }
               §§goto(addr108);
            }
            _loc1_.top = 9;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr108);
               }
            }
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
               _loc1_.alpha = 0.5;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._PlayfieldItemInventoryLockedSlotSkin_BriskImageDynaLib8_i()];
                  if(_loc2_)
                  {
                  }
                  §§goto(addr105);
               }
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr105:
               _loc1_.document = this;
               §§goto(addr108);
            }
         }
         addr108:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryLockedSlotSkin_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.maintainAspectRation = true;
            if(!_loc3_)
            {
               _loc1_.smoothing = true;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.maxWidth = 50;
                  if(!_loc3_)
                  {
                     _loc1_.maxHeight = 50;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.id = "itemGfx";
                        if(!_loc3_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc3_)
                              {
                              }
                           }
                        }
                     }
                  }
                  §§goto(addr93);
               }
               _loc1_.document = this;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr93);
            }
         }
         this.itemGfx = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr93);
         }
         addr93:
         BindingManager.executeBindings(this,"itemGfx",this.itemGfx);
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryLockedSlotSkin_BriskImageDynaLib9_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(_loc2_)
            {
            }
            §§goto(addr83);
         }
         _loc1_.dynaBmpSourceName = "icon_slot_locked";
         if(_loc2_ || Boolean(this))
         {
            _loc1_.left = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.top = 0;
               if(_loc3_)
               {
               }
               §§goto(addr98);
            }
            _loc1_.id = "lockedIcon";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr83);
                  }
               }
               §§goto(addr88);
            }
            §§goto(addr98);
         }
         addr83:
         _loc1_.document = this;
         if(_loc2_)
         {
            addr88:
            this.lockedIcon = _loc1_;
            if(!(_loc3_ && _loc3_))
            {
               addr98:
               BindingManager.executeBindings(this,"lockedIcon",this.lockedIcon);
            }
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get amountGroup() : HGroup
      {
         return this._1233113849amountGroup;
      }
      
      public function set amountGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1233113849amountGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1233113849amountGroup = param1;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"amountGroup",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get improvementGroup() : HGroup
      {
         return this._922505399improvementGroup;
      }
      
      public function set improvementGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._922505399improvementGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._922505399improvementGroup = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementGroup",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get improvementSlot1() : BriskImageDynaLib
      {
         return this._911601987improvementSlot1;
      }
      
      public function set improvementSlot1(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._911601987improvementSlot1;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._911601987improvementSlot1 = param1;
                  if(_loc3_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementSlot1",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get improvementSlot2() : BriskImageDynaLib
      {
         return this._911601986improvementSlot2;
      }
      
      public function set improvementSlot2(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._911601986improvementSlot2;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._911601986improvementSlot2 = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr42:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementSlot2",_loc2_,param1));
            }
            §§goto(addr50);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr42);
            }
         }
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get improvementSlot3() : BriskImageDynaLib
      {
         return this._911601985improvementSlot3;
      }
      
      public function set improvementSlot3(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._911601985improvementSlot3;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._911601985improvementSlot3 = param1;
                  if(_loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementSlot3",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get itemAmountLabel() : LocaLabel
      {
         return this._1376040855itemAmountLabel;
      }
      
      public function set itemAmountLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1376040855itemAmountLabel;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1376040855itemAmountLabel = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemAmountLabel",_loc2_,param1));
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get itemBackground() : BriskImageDynaLib
      {
         return this._1295462561itemBackground;
      }
      
      public function set itemBackground(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1295462561itemBackground;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1295462561itemBackground = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemBackground",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get itemGfx() : BriskImageDynaLib
      {
         return this._2116181862itemGfx;
      }
      
      public function set itemGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2116181862itemGfx;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemGfx",_loc2_,param1));
                  }
               }
            }
            §§goto(addr72);
         }
         this._2116181862itemGfx = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            §§goto(addr53);
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get lockedIcon() : BriskImageDynaLib
      {
         return this._1391742627lockedIcon;
      }
      
      public function set lockedIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1391742627lockedIcon;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1391742627lockedIcon = param1;
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"lockedIcon",_loc2_,param1));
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
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._899454237slotBg = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slotBg",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     §§goto(addr59);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : PlayfieldItemInventorySlotComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:PlayfieldItemInventorySlotComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
         addr73:
      }
   }
}

