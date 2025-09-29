package net.bigpoint.cityrama.view.playfieldItemInventory.ui.skins
{
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.model.inventory.PlayfieldItemInventoryViewProxy;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.playfieldItemInventory.ui.components.PlayfieldItemInventorySlotComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class PlayfieldItemInventoryOccupiedSlotSkin extends SparkSkin implements IStateClient2
   {
      private var _169992686_PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib10:BriskImageDynaLib;
      
      private var _514574038_PlayfieldItemInventoryOccupiedSlotSkin_Group1:Group;
      
      private var _2028875548_PlayfieldItemInventoryOccupiedSlotSkin_VGroup1:VGroup;
      
      private var _1233113849amountGroup:HGroup;
      
      private var _41846797blockedGroup:HGroup;
      
      private var _262472981departmentIcon:BriskImageDynaLib;
      
      private var _922505399improvementGroup:HGroup;
      
      private var _911601987improvementSlot1:BriskImageDynaLib;
      
      private var _911601986improvementSlot2:BriskImageDynaLib;
      
      private var _911601985improvementSlot3:BriskImageDynaLib;
      
      private var _1376040855itemAmountLabel:LocaLabel;
      
      private var _1295462561itemBackground:BriskImageDynaLib;
      
      private var _2116181862itemGfx:BriskImageDynaLib;
      
      private var _1282346808removeBtn:DynamicImageButton;
      
      private var _860889977removeSlotBg:BriskImageDynaLib;
      
      private var _311765527residentIcon:BriskImageDynaLib;
      
      private var _288785898residentIconGroup:HGroup;
      
      private var _899454237slotBg:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:PlayfieldItemInventorySlotComponent;
      
      public function PlayfieldItemInventoryOccupiedSlotSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_ || Boolean(this))
            {
               mx_internal::_document = this;
               if(_loc1_ || _loc1_)
               {
                  this.minHeight = 87;
                  if(_loc1_)
                  {
                     this.minWidth = 82;
                     if(_loc2_ && _loc1_)
                     {
                     }
                     §§goto(addr466);
                  }
               }
               states = [new State({
                  "name":"normal",
                  "overrides":[]
               }),new State({
                  "name":"over",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"slotBg",
                     "name":"dynaBmpSourceName",
                     "value":"slot_bg_blue"
                  }),new SetProperty().initializeFromObject({
                     "target":"_PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib10",
                     "name":"dynaBmpSourceName",
                     "value":"abort_over"
                  }),new SetProperty().initializeFromObject({
                     "target":"removeBtn",
                     "name":"includeInLayout",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"removeBtn",
                     "name":"visible",
                     "value":true
                  })]
               }),new State({
                  "name":"overNoRemove",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"slotBg",
                     "name":"dynaBmpSourceName",
                     "value":"slot_bg_blue"
                  })]
               }),new State({
                  "name":"overSelected",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"slotBg",
                     "name":"dynaBmpSourceName",
                     "value":"slot_bg_blue"
                  }),new SetProperty().initializeFromObject({
                     "target":"_PlayfieldItemInventoryOccupiedSlotSkin_Group1",
                     "name":"alpha",
                     "value":0.5
                  }),new SetProperty().initializeFromObject({
                     "target":"itemBackground",
                     "name":"alpha",
                     "value":0.5
                  }),new SetProperty().initializeFromObject({
                     "target":"_PlayfieldItemInventoryOccupiedSlotSkin_VGroup1",
                     "name":"alpha",
                     "value":0.5
                  }),new SetProperty().initializeFromObject({
                     "target":"_PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib10",
                     "name":"dynaBmpSourceName",
                     "value":"abort_over"
                  }),new SetProperty().initializeFromObject({
                     "target":"_PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib10",
                     "name":"includeInLayout",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"_PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib10",
                     "name":"visible",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"residentIconGroup",
                     "name":"alpha",
                     "value":0.5
                  }),new SetProperty().initializeFromObject({
                     "target":"departmentIcon",
                     "name":"alpha",
                     "value":0.5
                  })]
               }),new State({
                  "name":"overEmergencyBlocked",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"slotBg",
                     "name":"dynaBmpSourceName",
                     "value":"slot_bg_red"
                  }),new SetProperty().initializeFromObject({
                     "target":"_PlayfieldItemInventoryOccupiedSlotSkin_Group1",
                     "name":"alpha",
                     "value":0.5
                  }),new SetProperty().initializeFromObject({
                     "target":"itemBackground",
                     "name":"alpha",
                     "value":0.5
                  }),new SetProperty().initializeFromObject({
                     "target":"_PlayfieldItemInventoryOccupiedSlotSkin_VGroup1",
                     "name":"alpha",
                     "value":0.5
                  }),new SetProperty().initializeFromObject({
                     "target":"departmentIcon",
                     "name":"alpha",
                     "value":0.5
                  }),new SetProperty().initializeFromObject({
                     "target":"blockedGroup",
                     "name":"visible",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"blockedGroup",
                     "name":"includeInLayout",
                     "value":true
                  })]
               }),new State({
                  "name":"overItem",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"slotBg",
                     "name":"dynaBmpSourceName",
                     "value":"slot_bg_red"
                  })]
               }),new State({
                  "name":"disabled",
                  "overrides":[]
               }),new State({
                  "name":"selected",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"slotBg",
                     "name":"dynaBmpSourceName",
                     "value":"slot_bg_blue"
                  }),new SetProperty().initializeFromObject({
                     "target":"_PlayfieldItemInventoryOccupiedSlotSkin_Group1",
                     "name":"alpha",
                     "value":0.5
                  }),new SetProperty().initializeFromObject({
                     "target":"itemBackground",
                     "name":"alpha",
                     "value":0.5
                  }),new SetProperty().initializeFromObject({
                     "target":"_PlayfieldItemInventoryOccupiedSlotSkin_VGroup1",
                     "name":"alpha",
                     "value":0.5
                  }),new SetProperty().initializeFromObject({
                     "target":"_PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib10",
                     "name":"includeInLayout",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"_PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib10",
                     "name":"visible",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"residentIconGroup",
                     "name":"alpha",
                     "value":0.5
                  }),new SetProperty().initializeFromObject({
                     "target":"departmentIcon",
                     "name":"alpha",
                     "value":0.5
                  })]
               })];
               §§goto(addr93);
            }
            §§goto(addr83);
         }
         this.mxmlContent = [this._PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib1_i(),this._PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib2_i(),this._PlayfieldItemInventoryOccupiedSlotSkin_Group1_i(),this._PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib8_i(),this._PlayfieldItemInventoryOccupiedSlotSkin_VGroup1_i(),this._PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib10_i(),this._PlayfieldItemInventoryOccupiedSlotSkin_DynamicImageButton1_i(),this._PlayfieldItemInventoryOccupiedSlotSkin_HGroup3_i(),this._PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib12_i(),this._PlayfieldItemInventoryOccupiedSlotSkin_HGroup4_i()];
         if(_loc1_ || _loc1_)
         {
            addr83:
            this.currentState = "normal";
            if(_loc1_ || Boolean(this))
            {
               addr93:
            }
            §§goto(addr466);
         }
         addr466:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && _loc3_))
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
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      override public function setCurrentState(param1:String, param2:Boolean = true) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         §§push(param1);
         loop0:
         while(true)
         {
            var _loc3_:* = §§pop();
            if(_loc5_ || Boolean(this))
            {
               §§push("normal");
               if(_loc5_ || _loc3_)
               {
                  §§push(_loc3_);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc5_ || Boolean(param1))
                        {
                           §§push(0);
                           if(_loc4_ && _loc3_)
                           {
                              addr305:
                           }
                        }
                     }
                     else
                     {
                        §§push("selected");
                        if(_loc5_)
                        {
                           §§push(_loc3_);
                           if(_loc5_ || Boolean(this))
                           {
                           }
                           addr275:
                           if(§§pop() === §§pop())
                           {
                              if(_loc4_ && param2)
                              {
                              }
                           }
                           else
                           {
                              §§push("overSelected");
                           }
                           addr290:
                           §§push(3);
                           if(!(_loc4_ && param2))
                           {
                              §§goto(addr305);
                           }
                        }
                        addr288:
                        if(§§pop() === _loc3_)
                        {
                           §§goto(addr290);
                        }
                        else
                        {
                           §§push(4);
                        }
                     }
                     addr310:
                     switch(§§pop())
                     {
                        case 0:
                        case 1:
                           break;
                        case 2:
                        case 3:
                           §§push(this.hostComponent);
                           if(!_loc4_)
                           {
                              addr166:
                              §§push(§§pop().data);
                              if(_loc5_)
                              {
                                 if(§§pop().itemAtCursor)
                                 {
                                    if(_loc5_ || Boolean(this))
                                    {
                                       §§push(this.hostComponent);
                                       if(_loc5_)
                                       {
                                          §§push(§§pop().data);
                                          if(!(_loc4_ && Boolean(param1)))
                                          {
                                             §§push(§§pop().item);
                                             if(_loc5_ || param2)
                                             {
                                                if(§§pop() == this.hostComponent.data.itemAtCursor)
                                                {
                                                   if(!_loc4_)
                                                   {
                                                      §§push("overSelected");
                                                      if(_loc5_)
                                                      {
                                                         param1 = §§pop();
                                                         if(_loc5_ || _loc3_)
                                                         {
                                                            addr84:
                                                         }
                                                         addr186:
                                                         break;
                                                      }
                                                      addr183:
                                                      param1 = §§pop();
                                                      if(!_loc4_)
                                                      {
                                                         §§goto(addr186);
                                                      }
                                                   }
                                                   addr125:
                                                   §§push(this.hostComponent);
                                                   if(!(_loc4_ && Boolean(this)))
                                                   {
                                                      §§push(§§pop().data);
                                                      if(!_loc4_)
                                                      {
                                                         §§push(§§pop().emergencyRunning);
                                                         if(!_loc4_)
                                                         {
                                                            §§push(§§pop());
                                                            if(_loc5_ || Boolean(param1))
                                                            {
                                                            }
                                                            addr177:
                                                            if(§§pop())
                                                            {
                                                               if(!_loc4_)
                                                               {
                                                                  §§push("overEmergencyBlocked");
                                                                  if(_loc4_)
                                                                  {
                                                                     addr189:
                                                                     param1 = §§pop();
                                                                     if(_loc4_)
                                                                     {
                                                                     }
                                                                     break loop0;
                                                                  }
                                                                  §§goto(addr183);
                                                               }
                                                            }
                                                            §§goto(addr186);
                                                         }
                                                         if(§§pop())
                                                         {
                                                            if(_loc5_)
                                                            {
                                                            }
                                                         }
                                                         §§goto(addr177);
                                                      }
                                                   }
                                                }
                                                else
                                                {
                                                   §§push("overItem");
                                                   if(_loc5_ || _loc3_)
                                                   {
                                                      param1 = §§pop();
                                                      if(!_loc4_)
                                                      {
                                                         §§goto(addr84);
                                                      }
                                                      break;
                                                   }
                                                   addr110:
                                                   param1 = §§pop();
                                                   if(_loc4_ && _loc3_)
                                                   {
                                                   }
                                                   break;
                                                   §§goto(addr186);
                                                }
                                                addr118:
                                                §§goto(addr125);
                                             }
                                             else
                                             {
                                                addr100:
                                                §§push(§§pop().configItem.destroyable);
                                                if(!_loc4_)
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(!_loc4_)
                                                      {
                                                         §§push("over");
                                                         if(_loc5_)
                                                         {
                                                            §§goto(addr110);
                                                         }
                                                      }
                                                      §§goto(addr118);
                                                   }
                                                   else
                                                   {
                                                      §§push("overNoRemove");
                                                      if(_loc5_)
                                                      {
                                                         param1 = §§pop();
                                                         if(!_loc4_)
                                                         {
                                                            §§goto(addr125);
                                                         }
                                                      }
                                                   }
                                                   §§goto(addr183);
                                                }
                                             }
                                             §§pop();
                                             if(!_loc4_)
                                             {
                                                §§push(this.hostComponent);
                                             }
                                             §§goto(addr186);
                                          }
                                       }
                                    }
                                    break;
                                 }
                                 §§push(this.hostComponent);
                                 if(_loc5_)
                                 {
                                 }
                                 §§push(§§pop().data);
                              }
                              §§push(§§pop().item.sortCategory);
                              if(_loc4_ && Boolean(param1))
                              {
                                 continue;
                              }
                              §§goto(addr177);
                              §§push(§§pop() == PlayfieldItemInventoryViewProxy.CATEGORY_EMERGENCY_INVENTORY);
                           }
                           §§push(§§pop().data);
                           if(_loc5_ || Boolean(param1))
                           {
                              §§push(§§pop().item);
                              if(_loc5_)
                              {
                                 §§goto(addr100);
                              }
                           }
                           §§goto(addr166);
                        default:
                           §§goto(addr189);
                           §§push("normal");
                     }
                     super.setCurrentState(param1,param2);
                     break;
                  }
                  if(§§pop() === §§pop())
                  {
                     if(!_loc4_)
                     {
                        §§push(1);
                        if(_loc4_ && Boolean(param1))
                        {
                           §§goto(addr305);
                        }
                     }
                  }
                  else
                  {
                     §§push("over");
                     if(_loc5_ || Boolean(this))
                     {
                     }
                     §§goto(addr288);
                  }
                  §§goto(addr310);
               }
               §§push(_loc3_);
               if(!(_loc4_ && _loc3_))
               {
                  §§goto(addr275);
               }
               §§goto(addr288);
            }
            §§push(2);
            if(_loc5_)
            {
            }
            §§goto(addr310);
         }
      }
      
      private function handleRemoveBtnOver(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            this.slotBg.visible = this.slotBg.includeInLayout = false;
            if(!_loc4_)
            {
               this.removeSlotBg.visible = this.removeSlotBg.includeInLayout = true;
            }
         }
      }
      
      private function handleRemoveBtnOut(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            this.slotBg.visible = this.slotBg.includeInLayout = true;
            if(_loc3_)
            {
            }
            §§goto(addr46);
         }
         this.removeSlotBg.visible = this.removeSlotBg.includeInLayout = false;
         addr46:
      }
      
      private function _PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.top = 5;
               if(_loc3_ || Boolean(this))
               {
               }
               addr94:
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr104);
            }
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "item_master_bg_normal";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.id = "slotBg";
                  if(_loc2_ && _loc3_)
                  {
                  }
                  addr104:
                  BindingManager.executeBindings(this,"slotBg",this.slotBg);
                  return _loc1_;
               }
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     §§goto(addr94);
                  }
               }
            }
            §§goto(addr94);
         }
         this.slotBg = _loc1_;
         if(_loc2_)
         {
         }
         §§goto(addr94);
      }
      
      private function _PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || _loc3_)
            {
               _loc1_.top = 5;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.dynaLibName = "gui_ui_inventory";
                  if(_loc2_)
                  {
                     _loc1_.dynaBmpSourceName = "slot_bg_red";
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.includeInLayout = false;
                        if(_loc2_)
                        {
                        }
                        addr103:
                        BindingManager.executeBindings(this,"removeSlotBg",this.removeSlotBg);
                     }
                     _loc1_.visible = false;
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
               _loc1_.id = "removeSlotBg";
               if(_loc3_)
               {
               }
               addr98:
               this.removeSlotBg = _loc1_;
               if(!_loc3_)
               {
                  §§goto(addr103);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr103);
               }
            }
            §§goto(addr98);
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryOccupiedSlotSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.bottom = 0;
            if(_loc2_)
            {
               _loc1_.height = 22;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.top = 68;
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.alpha = 1;
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                     _loc1_.mxmlContent = [this._PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib3_c(),this._PlayfieldItemInventoryOccupiedSlotSkin_HGroup1_i(),this._PlayfieldItemInventoryOccupiedSlotSkin_HGroup2_i()];
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
                  addr104:
                  _loc1_.document = this;
                  if(!_loc3_)
                  {
                     addr109:
                     this._PlayfieldItemInventoryOccupiedSlotSkin_Group1 = _loc1_;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr125);
               }
            }
            _loc1_.id = "_PlayfieldItemInventoryOccupiedSlotSkin_Group1";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  addr125:
                  return _loc1_;
               }
               §§goto(addr109);
            }
            §§goto(addr104);
         }
         BindingManager.executeBindings(this,"_PlayfieldItemInventoryOccupiedSlotSkin_Group1",this._PlayfieldItemInventoryOccupiedSlotSkin_Group1);
         §§goto(addr104);
      }
      
      private function _PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.height = 22;
            if(_loc3_)
            {
               _loc1_.width = 59;
               if(_loc3_ || _loc2_)
               {
               }
            }
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr92);
         }
         _loc1_.dynaLibName = "gui_ui_inventory";
         if(!_loc2_)
         {
            _loc1_.dynaBmpSourceName = "building_postit";
            if(_loc3_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr92);
            }
         }
         _loc1_.document = this;
         addr92:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryOccupiedSlotSkin_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
                  _loc1_.top = 4;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.gap = 2;
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.visible = false;
                        if(_loc3_)
                        {
                        }
                        §§goto(addr120);
                     }
                  }
                  addr72:
                  _loc1_.id = "improvementGroup";
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                        §§goto(addr120);
                     }
                  }
                  §§goto(addr114);
               }
               addr104:
               this.improvementGroup = _loc1_;
               if(_loc2_ || Boolean(this))
               {
                  addr114:
                  BindingManager.executeBindings(this,"improvementGroup",this.improvementGroup);
               }
               §§goto(addr120);
            }
            _loc1_.mxmlContent = [this._PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib4_i(),this._PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib5_i(),this._PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib6_i()];
            if(_loc2_)
            {
               §§goto(addr72);
            }
            §§goto(addr120);
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr104);
         }
         addr120:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.height = 15;
            if(!_loc3_)
            {
               _loc1_.width = 15;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.dynaLibName = "gui_ui_inventory";
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.dynaBmpSourceName = "hip_locked";
                     if(_loc2_)
                     {
                     }
                     addr98:
                     BindingManager.executeBindings(this,"improvementSlot1",this.improvementSlot1);
                  }
               }
               _loc1_.id = "improvementSlot1";
               if(_loc2_ || _loc3_)
               {
               }
               addr93:
               this.improvementSlot1 = _loc1_;
               if(!_loc3_)
               {
                  §§goto(addr98);
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.document = this;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr98);
               }
            }
            §§goto(addr93);
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.height = 15;
            if(!_loc3_)
            {
               _loc1_.width = 15;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.dynaLibName = "gui_ui_inventory";
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.dynaBmpSourceName = "hip_locked";
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.id = "improvementSlot2";
                        if(_loc2_)
                        {
                        }
                     }
                     addr103:
                     BindingManager.executeBindings(this,"improvementSlot2",this.improvementSlot2);
                     §§goto(addr109);
                  }
               }
               §§goto(addr76);
            }
            addr93:
            this.improvementSlot2 = _loc1_;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr103);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               addr76:
               _loc1_.document = this;
               if(_loc2_ || _loc2_)
               {
               }
               addr109:
               return _loc1_;
            }
         }
         §§goto(addr93);
      }
      
      private function _PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.height = 15;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.width = 15;
               if(_loc3_)
               {
                  _loc1_.dynaLibName = "gui_ui_inventory";
                  if(_loc2_)
                  {
                  }
                  addr74:
                  _loc1_.document = this;
                  if(_loc3_ || Boolean(this))
                  {
                     addr84:
                     this.improvementSlot3 = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
               }
               _loc1_.dynaBmpSourceName = "hip_locked";
               if(_loc3_)
               {
                  _loc1_.id = "improvementSlot3";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                     §§goto(addr84);
                  }
               }
               §§goto(addr74);
            }
            §§goto(addr95);
         }
         BindingManager.executeBindings(this,"improvementSlot3",this.improvementSlot3);
         addr95:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryOccupiedSlotSkin_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
                  _loc1_.top = 4;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.visible = false;
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.mxmlContent = [this._PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib7_c(),this._PlayfieldItemInventoryOccupiedSlotSkin_LocaLabel1_i()];
                        if(!(_loc3_ && _loc3_))
                        {
                           _loc1_.id = "amountGroup";
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     addr107:
                     BindingManager.executeBindings(this,"amountGroup",this.amountGroup);
                  }
                  addr102:
                  this.amountGroup = _loc1_;
                  if(_loc2_)
                  {
                     §§goto(addr107);
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            §§goto(addr102);
         }
         §§goto(addr107);
      }
      
      private function _PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.height = 14;
            if(_loc2_)
            {
               _loc1_.width = 15;
               if(!_loc3_)
               {
                  _loc1_.dynaLibName = "gui_ui_inventory";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr66);
               }
               §§goto(addr63);
            }
         }
         _loc1_.dynaBmpSourceName = "amount_icon_mini";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
                  addr63:
                  _loc1_.document = this;
                  §§goto(addr66);
               }
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryOccupiedSlotSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.text = "1";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.styleName = "improvementAmount";
               if(!_loc2_)
               {
                  _loc1_.setStyle("paddingTop",3);
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.id = "itemAmountLabel";
                     if(_loc2_)
                     {
                     }
                     addr85:
                     BindingManager.executeBindings(this,"itemAmountLabel",this.itemAmountLabel);
                  }
               }
               addr75:
               this.itemAmountLabel = _loc1_;
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr85);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr75);
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
               _loc1_.top = 8;
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr44);
            }
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "bg_playfieldItem_blue";
               if(_loc2_)
               {
                  addr44:
                  _loc1_.width = 64;
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.height = 63;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.alpha = 1;
                        if(_loc2_ || _loc3_)
                        {
                        }
                        §§goto(addr98);
                     }
                  }
                  _loc1_.id = "itemBackground";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!_loc3_)
                        {
                           §§goto(addr98);
                        }
                     }
                  }
                  addr98:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr108);
               }
               addr108:
               BindingManager.executeBindings(this,"itemBackground",this.itemBackground);
               return _loc1_;
            }
            §§goto(addr98);
         }
         this.itemBackground = _loc1_;
         if(_loc3_)
         {
         }
         §§goto(addr98);
      }
      
      private function _PlayfieldItemInventoryOccupiedSlotSkin_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 64;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.height = 63;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.top = 9;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.horizontalCenter = 0;
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.verticalAlign = "middle";
                        if(_loc2_ && _loc2_)
                        {
                        }
                        addr92:
                        _loc1_.alpha = 1;
                        if(!_loc2_)
                        {
                           _loc1_.mxmlContent = [this._PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib9_i()];
                           if(_loc2_ && Boolean(this))
                           {
                           }
                           §§goto(addr157);
                        }
                     }
                     _loc1_.id = "_PlayfieldItemInventoryOccupiedSlotSkin_VGroup1";
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr157);
                  }
                  §§goto(addr136);
               }
            }
            _loc1_.horizontalAlign = "center";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr92);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               addr136:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  addr141:
                  this._PlayfieldItemInventoryOccupiedSlotSkin_VGroup1 = _loc1_;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr157);
               }
               BindingManager.executeBindings(this,"_PlayfieldItemInventoryOccupiedSlotSkin_VGroup1",this._PlayfieldItemInventoryOccupiedSlotSkin_VGroup1);
               addr157:
               return _loc1_;
            }
         }
         §§goto(addr141);
      }
      
      private function _PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib9_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.maintainAspectRation = true;
            if(_loc2_)
            {
               _loc1_.smoothing = true;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr98);
            }
            §§goto(addr71);
         }
         _loc1_.maxWidth = 50;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.maxHeight = 50;
            if(_loc2_)
            {
               _loc1_.id = "itemGfx";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§goto(addr71);
               }
            }
            addr71:
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr98);
               }
            }
            this.itemGfx = _loc1_;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr98);
         }
         addr98:
         BindingManager.executeBindings(this,"itemGfx",this.itemGfx);
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib10_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.height = 25;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.width = 25;
               if(_loc3_)
               {
                  _loc1_.dynaLibName = "gui_ui_inventory";
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.dynaBmpSourceName = "abort_normal";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr109);
                  }
                  addr77:
                  _loc1_.visible = false;
                  if(!_loc2_)
                  {
                     §§goto(addr82);
                  }
               }
               _loc1_.right = 0;
               if(!_loc2_)
               {
                  _loc1_.top = 0;
                  if(_loc3_)
                  {
                     _loc1_.includeInLayout = false;
                     if(_loc3_ || Boolean(this))
                     {
                        §§goto(addr77);
                     }
                     addr82:
                     _loc1_.id = "_PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib10";
                     if(_loc3_ || _loc2_)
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
               §§goto(addr109);
            }
            BindingManager.executeBindings(this,"_PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib10",this._PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib10);
            §§goto(addr109);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr109);
         }
         addr109:
         this._PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib10 = _loc1_;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryOccupiedSlotSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.styleName = "inventoryRemoveBtn";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.right = 0;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.top = 0;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.includeInLayout = false;
                     if(_loc2_)
                     {
                        _loc1_.visible = false;
                        if(_loc2_ || Boolean(_loc1_))
                        {
                        }
                        addr105:
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     addr132:
                     BindingManager.executeBindings(this,"removeBtn",this.removeBtn);
                     §§goto(addr138);
                  }
               }
               _loc1_.addEventListener("rollOver",this.__removeBtn_rollOver);
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.addEventListener("rollOut",this.__removeBtn_rollOut);
                  if(_loc2_)
                  {
                     _loc1_.id = "removeBtn";
                     if(!(_loc3_ && _loc2_))
                     {
                        §§goto(addr105);
                     }
                  }
                  addr138:
                  return _loc1_;
               }
               §§goto(addr132);
            }
            _loc1_.document = this;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr132);
         }
         this.removeBtn = _loc1_;
         if(_loc2_)
         {
         }
         §§goto(addr132);
      }
      
      public function __removeBtn_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleRemoveBtnOver(param1);
         }
      }
      
      public function __removeBtn_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.handleRemoveBtnOut(param1);
         }
      }
      
      private function _PlayfieldItemInventoryOccupiedSlotSkin_HGroup3_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.width = 26;
                  if(_loc3_)
                  {
                     _loc1_.height = 20;
                     if(_loc3_)
                     {
                     }
                     addr92:
                     _loc1_.mxmlContent = [this._PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib11_i()];
                     if(!(_loc2_ && _loc2_))
                     {
                        addr104:
                        _loc1_.id = "residentIconGroup";
                        if(!_loc2_)
                        {
                           if(!_loc1_.document)
                           {
                              if(!_loc2_)
                              {
                                 _loc1_.document = this;
                                 if(_loc3_ || Boolean(_loc1_))
                                 {
                                 }
                              }
                           }
                        }
                        §§goto(addr142);
                     }
                  }
               }
               addr82:
               _loc1_.alpha = 1;
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr92);
               }
               §§goto(addr136);
            }
            §§goto(addr131);
         }
         _loc1_.left = -2;
         if(!_loc2_)
         {
            _loc1_.top = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.visible = false;
               if(_loc3_)
               {
                  §§goto(addr82);
               }
               §§goto(addr104);
            }
         }
         addr131:
         this.residentIconGroup = _loc1_;
         if(!_loc2_)
         {
            addr136:
            BindingManager.executeBindings(this,"residentIconGroup",this.residentIconGroup);
            §§goto(addr142);
         }
         addr142:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib11_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(!_loc3_)
            {
               _loc1_.id = "residentIcon";
               if(_loc3_)
               {
               }
               §§goto(addr53);
            }
            §§goto(addr48);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr48:
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            §§goto(addr53);
         }
         addr53:
         this.residentIcon = _loc1_;
         if(!_loc3_)
         {
            BindingManager.executeBindings(this,"residentIcon",this.residentIcon);
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib12_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.height = 24;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.width = 20;
                  if(_loc3_)
                  {
                     _loc1_.alpha = 1;
                     if(_loc2_)
                     {
                     }
                     addr119:
                     _loc1_.document = this;
                     if(!(_loc2_ && _loc2_))
                     {
                        §§goto(addr129);
                     }
                  }
                  §§goto(addr82);
               }
               _loc1_.visible = false;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.includeInLayout = false;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     addr82:
                     _loc1_.top = 0;
                     if(_loc3_)
                     {
                     }
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                           §§goto(addr119);
                        }
                     }
                     §§goto(addr129);
                  }
                  §§goto(addr119);
               }
               §§goto(addr129);
            }
            _loc1_.left = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.id = "departmentIcon";
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr82);
               }
               §§goto(addr129);
            }
         }
         BindingManager.executeBindings(this,"departmentIcon",this.departmentIcon);
         addr129:
         this.departmentIcon = _loc1_;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryOccupiedSlotSkin_HGroup4_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.width = 72;
            if(_loc2_)
            {
               _loc1_.height = 87;
               if(!_loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.horizontalAlign = "center";
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.visible = false;
                        if(_loc2_ || _loc2_)
                        {
                           _loc1_.includeInLayout = false;
                           if(_loc2_)
                           {
                              _loc1_.horizontalCenter = 0;
                              if(_loc3_ && Boolean(this))
                              {
                              }
                              §§goto(addr146);
                           }
                           addr96:
                           _loc1_.mxmlContent = [this._PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib13_c()];
                           if(_loc3_)
                           {
                           }
                        }
                        _loc1_.id = "blockedGroup";
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                        §§goto(addr140);
                     }
                  }
               }
               §§goto(addr130);
            }
            _loc1_.top = 5;
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr96);
            }
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            addr130:
            this.blockedGroup = _loc1_;
            if(_loc2_ || Boolean(_loc1_))
            {
               addr140:
               BindingManager.executeBindings(this,"blockedGroup",this.blockedGroup);
               §§goto(addr146);
            }
            addr146:
            return _loc1_;
         }
         §§goto(addr140);
      }
      
      private function _PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib13_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(_loc3_)
            {
            }
            §§goto(addr49);
         }
         _loc1_.dynaBmpSourceName = "icon_no";
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr49);
         }
         addr49:
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get _PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib10() : BriskImageDynaLib
      {
         return this._169992686_PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib10;
      }
      
      public function set _PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib10(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._169992686_PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib10;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._169992686_PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib10 = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_PlayfieldItemInventoryOccupiedSlotSkin_BriskImageDynaLib10",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _PlayfieldItemInventoryOccupiedSlotSkin_Group1() : Group
      {
         return this._514574038_PlayfieldItemInventoryOccupiedSlotSkin_Group1;
      }
      
      public function set _PlayfieldItemInventoryOccupiedSlotSkin_Group1(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._514574038_PlayfieldItemInventoryOccupiedSlotSkin_Group1;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._514574038_PlayfieldItemInventoryOccupiedSlotSkin_Group1 = param1;
                  if(_loc3_ || _loc3_)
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_PlayfieldItemInventoryOccupiedSlotSkin_Group1",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get _PlayfieldItemInventoryOccupiedSlotSkin_VGroup1() : VGroup
      {
         return this._2028875548_PlayfieldItemInventoryOccupiedSlotSkin_VGroup1;
      }
      
      public function set _PlayfieldItemInventoryOccupiedSlotSkin_VGroup1(param1:VGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2028875548_PlayfieldItemInventoryOccupiedSlotSkin_VGroup1;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._2028875548_PlayfieldItemInventoryOccupiedSlotSkin_VGroup1 = param1;
                  if(!_loc3_)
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
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_PlayfieldItemInventoryOccupiedSlotSkin_VGroup1",_loc2_,param1));
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get amountGroup() : HGroup
      {
         return this._1233113849amountGroup;
      }
      
      public function set amountGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1233113849amountGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._1233113849amountGroup = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"amountGroup",_loc2_,param1));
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
      public function get blockedGroup() : HGroup
      {
         return this._41846797blockedGroup;
      }
      
      public function set blockedGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._41846797blockedGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._41846797blockedGroup = param1;
                  if(_loc3_)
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
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"blockedGroup",_loc2_,param1));
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get departmentIcon() : BriskImageDynaLib
      {
         return this._262472981departmentIcon;
      }
      
      public function set departmentIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._262472981departmentIcon;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._262472981departmentIcon = param1;
                  if(_loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"departmentIcon",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr59);
            }
         }
         addr67:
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
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._922505399improvementGroup = param1;
                  if(_loc3_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementGroup",_loc2_,param1));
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._911601987improvementSlot1;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr68);
         }
         this._911601987improvementSlot1 = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementSlot1",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get improvementSlot2() : BriskImageDynaLib
      {
         return this._911601986improvementSlot2;
      }
      
      public function set improvementSlot2(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._911601986improvementSlot2;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr73);
         }
         this._911601986improvementSlot2 = param1;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || _loc3_)
               {
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementSlot2",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get improvementSlot3() : BriskImageDynaLib
      {
         return this._911601985improvementSlot3;
      }
      
      public function set improvementSlot3(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._911601985improvementSlot3;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementSlot3",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._911601985improvementSlot3 = param1;
         if(_loc3_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
            }
            addr67:
            return;
         }
         §§goto(addr59);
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1376040855itemAmountLabel = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemAmountLabel",_loc2_,param1));
            }
         }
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
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1295462561itemBackground = param1;
                  if(_loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemBackground",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || _loc3_)
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get itemGfx() : BriskImageDynaLib
      {
         return this._2116181862itemGfx;
      }
      
      public function set itemGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2116181862itemGfx;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._2116181862itemGfx = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemGfx",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get removeBtn() : DynamicImageButton
      {
         return this._1282346808removeBtn;
      }
      
      public function set removeBtn(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1282346808removeBtn;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._1282346808removeBtn = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"removeBtn",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get removeSlotBg() : BriskImageDynaLib
      {
         return this._860889977removeSlotBg;
      }
      
      public function set removeSlotBg(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._860889977removeSlotBg;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._860889977removeSlotBg = param1;
                  if(_loc4_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"removeSlotBg",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get residentIcon() : BriskImageDynaLib
      {
         return this._311765527residentIcon;
      }
      
      public function set residentIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._311765527residentIcon;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._311765527residentIcon = param1;
                  if(_loc4_)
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
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"residentIcon",_loc2_,param1));
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get residentIconGroup() : HGroup
      {
         return this._288785898residentIconGroup;
      }
      
      public function set residentIconGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._288785898residentIconGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._288785898residentIconGroup = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"residentIconGroup",_loc2_,param1));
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
      public function get slotBg() : BriskImageDynaLib
      {
         return this._899454237slotBg;
      }
      
      public function set slotBg(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._899454237slotBg;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._899454237slotBg = param1;
                  if(_loc4_)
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slotBg",_loc2_,param1));
         addr67:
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(_loc2_))
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._213507019hostComponent = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         addr62:
      }
   }
}

