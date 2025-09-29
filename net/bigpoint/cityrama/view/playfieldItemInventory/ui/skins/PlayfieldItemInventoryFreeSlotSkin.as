package net.bigpoint.cityrama.view.playfieldItemInventory.ui.skins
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
   import mx.core.IStateClient2;
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.states.SetProperty;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.playfieldItemInventory.ui.components.PlayfieldItemInventorySlotComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class PlayfieldItemInventoryFreeSlotSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      public var _PlayfieldItemInventoryFreeSlotSkin_HGroup3:HGroup;
      
      private var _41846797blockedGroup:HGroup;
      
      private var _262472981departmentIcon:BriskImageDynaLib;
      
      private var _922505399improvementGroup:HGroup;
      
      private var _911601987improvementSlot1:BriskImageDynaLib;
      
      private var _911601986improvementSlot2:BriskImageDynaLib;
      
      private var _911601985improvementSlot3:BriskImageDynaLib;
      
      private var _1376040855itemAmountLabel:LocaLabel;
      
      private var _1295462561itemBackground:BriskImageDynaLib;
      
      private var _2116181862itemGfx:BriskImageDynaLib;
      
      private var _1384890473previewGroup:Group;
      
      private var _311765527residentIcon:BriskImageDynaLib;
      
      private var _288785898residentIconGroup:HGroup;
      
      private var _899454237slotBg:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:PlayfieldItemInventorySlotComponent;
      
      public function PlayfieldItemInventoryFreeSlotSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc4_ && _loc3_))
         {
            §§push(null);
            if(!(_loc4_ && _loc1_))
            {
               §§pop().§§slot[1] = §§pop();
               if(!_loc4_)
               {
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                  }
                  addr158:
                  §§pop().§§slot[3] = this;
                  if(!(_loc4_ && _loc1_))
                  {
                     addr168:
                     if(_watcherSetupUtil == null)
                     {
                        if(_loc3_ || _loc3_)
                        {
                           §§push(§§newactivation());
                           if(!_loc4_)
                           {
                              addr181:
                              §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_playfieldItemInventory_ui_skins_PlayfieldItemInventoryFreeSlotSkinWatcherSetupUtil");
                              if(_loc3_)
                              {
                                 addr188:
                                 §§push(§§newactivation());
                                 if(_loc3_)
                                 {
                                    addr191:
                                    §§pop().§§slot[5]["init"](null);
                                    if(_loc3_ || _loc3_)
                                    {
                                    }
                                    addr316:
                                    states = [new State({
                                       "name":"normal",
                                       "overrides":[]
                                    }),new State({
                                       "name":"over",
                                       "overrides":[new SetProperty().initializeFromObject({
                                          "target":"slotBg",
                                          "name":"dynaBmpSourceName",
                                          "value":"slot_bg_blue"
                                       })]
                                    }),new State({
                                       "name":"overBlocked",
                                       "overrides":[new SetProperty().initializeFromObject({
                                          "target":"slotBg",
                                          "name":"dynaBmpSourceName",
                                          "value":"slot_bg_red"
                                       }),new SetProperty().initializeFromObject({
                                          "target":"blockedGroup",
                                          "name":"visible",
                                          "value":true
                                       })]
                                    }),new State({
                                       "name":"overItem",
                                       "overrides":[new SetProperty().initializeFromObject({
                                          "target":"slotBg",
                                          "name":"dynaBmpSourceName",
                                          "value":"slot_bg_green"
                                       }),new SetProperty().initializeFromObject({
                                          "target":"previewGroup",
                                          "name":"visible",
                                          "value":true
                                       }),new SetProperty().initializeFromObject({
                                          "target":"previewGroup",
                                          "name":"includeInLayout",
                                          "value":true
                                       })]
                                    }),new State({
                                       "name":"disabled",
                                       "overrides":[]
                                    })];
                                    addr425:
                                    if(_loc3_ || Boolean(this))
                                    {
                                       addr421:
                                       §§push(§§newactivation());
                                    }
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
                                                if(_loc4_ && Boolean(this))
                                                {
                                                   break;
                                                }
                                                §§push(§§newactivation());
                                                if(_loc3_)
                                                {
                                                   §§push(§§pop().§§slot[4]);
                                                   if(_loc3_)
                                                   {
                                                      §§push(uint(§§pop() + 1));
                                                      if(!_loc4_)
                                                      {
                                                         §§push(§§newactivation());
                                                         if(_loc3_ || _loc1_)
                                                         {
                                                            §§pop().§§slot[4] = §§pop();
                                                            if(!_loc3_)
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
                              }
                           }
                           addr422:
                           §§pop().§§slot[4] = 0;
                           §§goto(addr425);
                        }
                        addr280:
                        this.minWidth = 82;
                        if(!(_loc4_ && _loc1_))
                        {
                           this.mxmlContent = [this._PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib1_i(),this._PlayfieldItemInventoryFreeSlotSkin_HGroup1_i(),this._PlayfieldItemInventoryFreeSlotSkin_Group1_i()];
                           if(!(_loc4_ && _loc2_))
                           {
                              addr306:
                              this.currentState = "normal";
                              if(_loc3_ || Boolean(this))
                              {
                                 §§goto(addr316);
                              }
                           }
                           §§goto(addr421);
                        }
                        §§goto(addr316);
                     }
                  }
                  _watcherSetupUtil.setup(this,function(param1:String):*
                  {
                     return target[param1];
                  },function(param1:String):*
                  {
                     return PlayfieldItemInventoryFreeSlotSkin[param1];
                  },bindings,watchers);
                  if(_loc4_ && _loc3_)
                  {
                  }
                  §§goto(addr280);
               }
               mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
               if(_loc3_ || _loc1_)
               {
                  mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                  if(_loc3_)
                  {
                  }
                  §§goto(addr316);
               }
               addr270:
               this.minHeight = 87;
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr280);
               }
               §§goto(addr421);
            }
            addr61:
            §§pop().§§slot[5] = §§pop();
            if(!_loc4_)
            {
               this.mx_internal::_bindings = [];
               if(_loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(!(_loc4_ && _loc1_))
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc3_ || _loc1_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!(_loc4_ && _loc2_))
                        {
                           super();
                           if(!(_loc4_ && Boolean(this)))
                           {
                              mx_internal::_document = this;
                              if(_loc3_ || _loc2_)
                              {
                              }
                              addr150:
                              §§push(§§newactivation());
                              if(_loc3_ || _loc1_)
                              {
                                 §§goto(addr158);
                              }
                              §§goto(addr181);
                           }
                        }
                        §§goto(addr270);
                     }
                     §§push(§§newactivation());
                     if(!_loc4_)
                     {
                        §§pop().§§slot[1] = this._PlayfieldItemInventoryFreeSlotSkin_bindingsSetup();
                        if(_loc3_)
                        {
                        }
                        §§goto(addr168);
                     }
                     §§goto(addr422);
                  }
                  §§goto(addr306);
               }
               §§goto(addr188);
            }
            §§push(§§newactivation());
            if(_loc3_ || Boolean(this))
            {
               §§pop().§§slot[2] = [];
               if(!(_loc4_ && _loc3_))
               {
                  §§goto(addr150);
               }
               §§goto(addr306);
            }
            §§goto(addr191);
         }
         §§push(null);
         if(_loc3_)
         {
            §§pop().§§slot[3] = §§pop();
            if(_loc3_ || _loc1_)
            {
               §§push(§§newactivation());
               if(!(_loc4_ && _loc2_))
               {
                  §§push(null);
               }
               §§goto(addr422);
            }
            §§goto(addr191);
         }
         §§goto(addr61);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            PlayfieldItemInventoryFreeSlotSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && _loc3_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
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
         if(_loc1_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      override public function setCurrentState(param1:String, param2:Boolean = true) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:* = param1;
         if(!_loc4_)
         {
            §§push("normal");
            if(_loc5_ || Boolean(this))
            {
               §§push(_loc3_);
               if(!(_loc4_ && Boolean(param1)))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc5_ || param2))
                     {
                        addr179:
                        §§push(1);
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  else
                  {
                     §§push("over");
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        §§push(_loc3_);
                        if(_loc5_)
                        {
                        }
                        addr185:
                        if(§§pop() === §§pop())
                        {
                           addr186:
                           §§push(2);
                           if(_loc4_ && param2)
                           {
                           }
                        }
                        else
                        {
                           §§push(3);
                        }
                     }
                  }
                  §§goto(addr206);
               }
               if(§§pop() === §§pop())
               {
                  if(!_loc4_)
                  {
                     §§goto(addr179);
                  }
                  §§goto(addr206);
               }
               else
               {
                  §§push("overSelected");
               }
               §§goto(addr186);
            }
            §§goto(addr185);
            §§push(_loc3_);
         }
         §§push(0);
         if(_loc4_)
         {
         }
         addr206:
         switch(§§pop())
         {
            case 0:
               break;
            case 1:
            case 2:
               §§push(this.hostComponent);
               if(!_loc4_)
               {
                  §§push(§§pop().data);
                  if(_loc5_ || Boolean(_loc3_))
                  {
                     §§push(§§pop().itemAtCursor);
                     if(_loc5_ || param2)
                     {
                        if(§§pop())
                        {
                           addr120:
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§push(this.hostComponent);
                           }
                           break;
                        }
                        §§push("over");
                        if(_loc4_ && Boolean(this))
                        {
                           addr123:
                           param1 = §§pop();
                           if(_loc5_ || Boolean(param1))
                           {
                           }
                           break;
                        }
                        addr131:
                        break;
                        addr112:
                        param1 = §§pop();
                        if(_loc5_ || Boolean(this))
                        {
                           §§goto(addr120);
                        }
                        else
                        {
                           §§goto(addr131);
                        }
                     }
                     addr50:
                     if(§§pop().isBlocked)
                     {
                        if(_loc5_)
                        {
                           §§push("overBlocked");
                           if(!(_loc4_ && Boolean(param1)))
                           {
                              param1 = §§pop();
                              if(_loc4_ && Boolean(_loc3_))
                              {
                              }
                              addr96:
                           }
                        }
                     }
                     else
                     {
                        §§push("overItem");
                        if(_loc5_ || Boolean(param1))
                        {
                           param1 = §§pop();
                           if(_loc5_ || param2)
                           {
                              this.setPreviewItem();
                              if(_loc5_ || Boolean(param1))
                              {
                              }
                           }
                           §§goto(addr96);
                        }
                     }
                     §§goto(addr120);
                  }
                  addr49:
                  §§goto(addr50);
                  §§push(§§pop().itemAtCursor);
               }
               §§goto(addr49);
               §§push(§§pop().data);
            default:
               §§goto(addr123);
               §§push("normal");
         }
         super.setCurrentState(param1,param2);
      }
      
      private function setPreviewItem() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this.hostComponent);
            if(!_loc3_)
            {
               §§push(§§pop().data);
               if(!(_loc3_ && _loc2_))
               {
                  §§push(§§pop().itemAtCursor);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(§§pop())
                     {
                        addr110:
                        if(_loc2_ || _loc2_)
                        {
                           this.itemBackground.briskDynaVo = this.hostComponent.data.itemAtCursor.bgGfxVo;
                           addr263:
                           if(!(_loc3_ && _loc2_))
                           {
                              this.itemGfx.briskDynaVo = this.hostComponent.data.itemAtCursor.playfieldItemGfxVo;
                              if(_loc2_)
                              {
                                 this.improvementGroup.visible = this.hostComponent.data.itemAtCursor.improvementGfx != null;
                                 addr151:
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§push(this.hostComponent);
                                    if(_loc2_ || _loc2_)
                                    {
                                    }
                                    addr197:
                                    §§push(§§pop().data);
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       addr205:
                                       §§push(§§pop().itemAtCursor);
                                       if(_loc2_)
                                       {
                                          if(§§pop().residentGfx)
                                          {
                                             if(!(_loc3_ && _loc3_))
                                             {
                                                addr217:
                                                this.residentIcon.briskDynaVo = this.hostComponent.data.itemAtCursor.residentGfx;
                                                if(_loc2_)
                                                {
                                                }
                                             }
                                          }
                                       }
                                    }
                                    §§push(§§pop().itemAtCursor);
                                 }
                                 this.improvementSlot3.briskDynaVo = this.hostComponent.data.itemAtCursor.improvementGfx[2];
                                 if(!_loc3_)
                                 {
                                    addr163:
                                    this.residentIconGroup.visible = this.residentIconGroup.includeInLayout = this.hostComponent.data.itemAtCursor.residentGfx != null;
                                    if(_loc3_ && _loc3_)
                                    {
                                    }
                                 }
                              }
                              §§push(this.hostComponent);
                              if(_loc2_ || _loc3_)
                              {
                                 §§goto(addr197);
                              }
                              addr265:
                              §§goto(addr197);
                              §§push(§§pop().data);
                           }
                           §§goto(addr265);
                           §§push(this.hostComponent);
                        }
                        this.improvementSlot1.briskDynaVo = this.hostComponent.data.itemAtCursor.improvementGfx[0];
                        if(_loc2_ || _loc3_)
                        {
                           this.improvementSlot2.briskDynaVo = this.hostComponent.data.itemAtCursor.improvementGfx[1];
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§goto(addr151);
                           }
                           §§goto(addr217);
                        }
                        this.departmentIcon.briskDynaVo = this.hostComponent.data.itemAtCursor.departmentGfx;
                        addr271:
                     }
                     §§goto(addr279);
                  }
                  addr267:
                  if(§§pop().departmentGfx)
                  {
                     if(_loc2_)
                     {
                        §§goto(addr271);
                     }
                  }
                  §§goto(addr279);
               }
               addr98:
               §§push(§§pop().itemAtCursor);
               if(!_loc3_)
               {
                  if(§§pop().improvementGfx)
                  {
                     if(!(_loc3_ && _loc3_))
                     {
                        §§goto(addr110);
                     }
                     §§goto(addr279);
                  }
                  §§goto(addr163);
               }
               §§goto(addr267);
            }
            §§push(§§pop().data);
            if(_loc2_)
            {
               §§goto(addr98);
            }
            §§goto(addr205);
         }
         §§push(this.departmentIcon);
         if(!_loc3_)
         {
            §§push(this.departmentIcon);
            §§push(this.hostComponent.data.itemAtCursor.departmentGfx == null);
            if(_loc2_ || _loc2_)
            {
               §§push(!§§pop());
            }
            §§pop().visible = §§pop().includeInLayout = §§pop();
            if(_loc2_)
            {
               §§goto(addr263);
            }
            addr279:
            return;
         }
         §§goto(addr110);
      }
      
      private function _PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.top = 5;
               if(!_loc2_)
               {
                  _loc1_.dynaLibName = "gui_ui_inventory";
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.dynaBmpSourceName = "item_master_bg_normal";
                     if(_loc2_)
                     {
                     }
                  }
                  _loc1_.id = "slotBg";
                  if(_loc3_ || _loc2_)
                  {
                  }
                  addr89:
                  this.slotBg = _loc1_;
                  if(_loc3_ || _loc3_)
                  {
                     addr99:
                     BindingManager.executeBindings(this,"slotBg",this.slotBg);
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr99);
               }
            }
            §§goto(addr89);
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryFreeSlotSkin_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.width = 72;
            if(_loc3_ || _loc3_)
            {
               _loc1_.height = 87;
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr104);
            }
            _loc1_.verticalAlign = "middle";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.visible = false;
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.horizontalCenter = 0;
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.top = 5;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr104);
                     }
                     _loc1_.mxmlContent = [this._PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib2_c()];
                     if(_loc3_)
                     {
                        _loc1_.id = "blockedGroup";
                        if(_loc3_ || _loc2_)
                        {
                           addr104:
                           if(!_loc1_.document)
                           {
                              if(_loc2_ && Boolean(this))
                              {
                              }
                              §§goto(addr141);
                           }
                           this.blockedGroup = _loc1_;
                           if(_loc3_ || Boolean(this))
                           {
                           }
                           §§goto(addr141);
                        }
                     }
                  }
                  §§goto(addr141);
               }
            }
            §§goto(addr104);
         }
         _loc1_.document = this;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr104);
         }
         addr141:
         BindingManager.executeBindings(this,"blockedGroup",this.blockedGroup);
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "icon_no";
               if(!(_loc2_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr62);
               }
            }
         }
         _loc1_.document = this;
         addr62:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryFreeSlotSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.visible = false;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.includeInLayout = false;
               if(_loc3_)
               {
               }
               addr94:
               this.previewGroup = _loc1_;
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr110);
            }
            §§goto(addr104);
         }
         _loc1_.percentWidth = 100;
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._PlayfieldItemInventoryFreeSlotSkin_Group2_c(),this._PlayfieldItemInventoryFreeSlotSkin_HGroup4_i(),this._PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib11_i()];
            if(_loc2_ || _loc2_)
            {
               _loc1_.id = "previewGroup";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc3_)
                     {
                     }
                     §§goto(addr104);
                  }
               }
               _loc1_.document = this;
               if(_loc2_ || _loc2_)
               {
               }
               addr104:
               BindingManager.executeBindings(this,"previewGroup",this.previewGroup);
               addr110:
               return _loc1_;
            }
         }
         §§goto(addr94);
      }
      
      private function _PlayfieldItemInventoryFreeSlotSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.mxmlContent = [this._PlayfieldItemInventoryFreeSlotSkin_Group3_c(),this._PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib8_i(),this._PlayfieldItemInventoryFreeSlotSkin_VGroup1_c()];
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryFreeSlotSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.bottom = 0;
            if(_loc2_)
            {
               _loc1_.height = 22;
               if(_loc2_)
               {
               }
               addr94:
               _loc1_.document = this;
            }
            §§goto(addr97);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_)
         {
            _loc1_.top = 68;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr97);
         }
         _loc1_.alpha = 0.5;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.mxmlContent = [this._PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib3_c(),this._PlayfieldItemInventoryFreeSlotSkin_HGroup2_i(),this._PlayfieldItemInventoryFreeSlotSkin_HGroup3_i()];
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr94);
                  }
               }
            }
         }
         addr97:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.height = 22;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr81);
         }
         _loc1_.width = 59;
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaLibName = "gui_ui_inventory";
               if(_loc2_)
               {
                  _loc1_.dynaBmpSourceName = "building_postit";
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr81);
               }
               §§goto(addr78);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr78:
               _loc1_.document = this;
               §§goto(addr81);
            }
         }
         addr81:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryFreeSlotSkin_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.top = 4;
                  if(!_loc3_)
                  {
                     _loc1_.gap = 2;
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.visible = false;
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           _loc1_.mxmlContent = [this._PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib4_i(),this._PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib5_i(),this._PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib6_i()];
                           if(_loc2_)
                           {
                           }
                        }
                        _loc1_.id = "improvementGroup";
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr125);
            }
         }
         this.improvementGroup = _loc1_;
         if(!_loc3_)
         {
            BindingManager.executeBindings(this,"improvementGroup",this.improvementGroup);
         }
         addr125:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.height = 15;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr88);
         }
         _loc1_.width = 15;
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(_loc2_)
            {
            }
            addr83:
            this.improvementSlot1 = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr88);
         }
         _loc1_.dynaBmpSourceName = "hip_locked";
         if(_loc2_ || _loc2_)
         {
            _loc1_.id = "improvementSlot1";
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr88);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               addr88:
               BindingManager.executeBindings(this,"improvementSlot1",this.improvementSlot1);
               return _loc1_;
            }
         }
         §§goto(addr83);
      }
      
      private function _PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.height = 15;
            if(_loc2_)
            {
            }
            addr72:
            _loc1_.document = this;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr89:
               this.improvementSlot2 = _loc1_;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr105);
            }
            §§goto(addr99);
         }
         _loc1_.width = 15;
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "hip_locked";
               if(_loc3_ || Boolean(_loc1_))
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
               §§goto(addr89);
            }
            addr99:
            BindingManager.executeBindings(this,"improvementSlot2",this.improvementSlot2);
            addr105:
            return _loc1_;
         }
         §§goto(addr72);
      }
      
      private function _PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.height = 15;
            if(_loc2_)
            {
               _loc1_.width = 15;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.dynaLibName = "gui_ui_inventory";
                  if(_loc2_)
                  {
                     _loc1_.dynaBmpSourceName = "hip_locked";
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
               addr71:
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr114);
               }
            }
            _loc1_.id = "improvementSlot3";
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr71);
            }
            §§goto(addr108);
         }
         this.improvementSlot3 = _loc1_;
         if(_loc2_ || _loc2_)
         {
            addr108:
            BindingManager.executeBindings(this,"improvementSlot3",this.improvementSlot3);
            §§goto(addr114);
         }
         addr114:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryFreeSlotSkin_HGroup3_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
                  _loc1_.top = 4;
                  if(_loc2_)
                  {
                     _loc1_.mxmlContent = [this._PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib7_c(),this._PlayfieldItemInventoryFreeSlotSkin_LocaLabel1_i()];
                     if(_loc2_ || _loc3_)
                     {
                        _loc1_.id = "_PlayfieldItemInventoryFreeSlotSkin_HGroup3";
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                     addr85:
                     _loc1_.document = this;
                     if(_loc2_ || Boolean(this))
                     {
                        addr102:
                        this._PlayfieldItemInventoryFreeSlotSkin_HGroup3 = _loc1_;
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr118);
               }
               §§goto(addr112);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr85);
            }
            addr112:
            BindingManager.executeBindings(this,"_PlayfieldItemInventoryFreeSlotSkin_HGroup3",this._PlayfieldItemInventoryFreeSlotSkin_HGroup3);
            addr118:
            return _loc1_;
         }
         §§goto(addr102);
      }
      
      private function _PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.height = 14;
            if(_loc3_)
            {
            }
            §§goto(addr66);
         }
         _loc1_.width = 15;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "amount_icon_mini";
               if(_loc2_)
               {
               }
               §§goto(addr66);
            }
            §§goto(addr63);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr63:
               _loc1_.document = this;
               §§goto(addr66);
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryFreeSlotSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.text = "1";
            if(!_loc3_)
            {
               _loc1_.styleName = "improvementAmount";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.setStyle("paddingTop",3);
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.id = "itemAmountLabel";
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || _loc2_)
                           {
                              _loc1_.document = this;
                              if(_loc3_ && Boolean(this))
                              {
                              }
                           }
                        }
                        this.itemAmountLabel = _loc1_;
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr105);
            }
         }
         BindingManager.executeBindings(this,"itemAmountLabel",this.itemAmountLabel);
         addr105:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.top = 8;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.dynaLibName = "gui_ui_inventory";
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.dynaBmpSourceName = "bg_playfieldItem_blue";
                     if(_loc2_)
                     {
                        _loc1_.width = 64;
                        if(_loc2_)
                        {
                           _loc1_.height = 63;
                           if(_loc2_)
                           {
                              _loc1_.alpha = 0.5;
                              if(_loc2_ || _loc2_)
                              {
                              }
                           }
                           addr103:
                           _loc1_.document = this;
                           if(_loc2_ || _loc2_)
                           {
                           }
                        }
                        §§goto(addr124);
                     }
                  }
                  §§goto(addr118);
               }
            }
            _loc1_.id = "itemBackground";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     §§goto(addr103);
                  }
               }
            }
            §§goto(addr118);
         }
         this.itemBackground = _loc1_;
         if(_loc2_)
         {
            addr118:
            BindingManager.executeBindings(this,"itemBackground",this.itemBackground);
            §§goto(addr124);
         }
         addr124:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryFreeSlotSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.width = 64;
            if(!_loc2_)
            {
               _loc1_.height = 63;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr72);
            }
            addr67:
            _loc1_.horizontalAlign = "center";
            if(_loc3_)
            {
               §§goto(addr72);
            }
            §§goto(addr84);
         }
         _loc1_.top = 9;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.verticalAlign = "middle";
               if(!_loc2_)
               {
                  §§goto(addr67);
               }
               §§goto(addr91);
            }
            addr72:
            _loc1_.alpha = 0.5;
            if(!_loc2_)
            {
               addr84:
               _loc1_.mxmlContent = [this._PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib9_i()];
               if(!_loc2_)
               {
                  addr91:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
               }
               §§goto(addr104);
            }
            _loc1_.document = this;
            addr104:
            return _loc1_;
         }
         §§goto(addr84);
      }
      
      private function _PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib9_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.maintainAspectRation = true;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.smoothing = true;
               if(_loc2_ && Boolean(this))
               {
               }
               addr72:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                     addr109:
                     BindingManager.executeBindings(this,"itemGfx",this.itemGfx);
                  }
               }
               addr99:
               this.itemGfx = _loc1_;
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr109);
               }
            }
            return _loc1_;
         }
         _loc1_.maxWidth = 50;
         if(!_loc2_)
         {
            _loc1_.maxHeight = 50;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.id = "itemGfx";
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr99);
            }
            §§goto(addr109);
         }
         §§goto(addr72);
      }
      
      private function _PlayfieldItemInventoryFreeSlotSkin_HGroup4_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
                  _loc1_.width = 26;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.height = 20;
                     if(_loc2_)
                     {
                        _loc1_.left = -2;
                        if(_loc2_)
                        {
                           _loc1_.top = 0;
                           if(!_loc3_)
                           {
                              _loc1_.visible = false;
                              if(_loc2_ || Boolean(_loc1_))
                              {
                              }
                              addr135:
                              BindingManager.executeBindings(this,"residentIconGroup",this.residentIconGroup);
                           }
                           addr130:
                           this.residentIconGroup = _loc1_;
                           if(_loc2_)
                           {
                              §§goto(addr135);
                           }
                        }
                     }
                     addr98:
                     _loc1_.id = "residentIconGroup";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr135);
                  }
                  _loc1_.includeInLayout = false;
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.alpha = 0.5;
                     if(!_loc3_)
                     {
                        _loc1_.mxmlContent = [this._PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib10_i()];
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr135);
                  }
                  §§goto(addr98);
               }
               return _loc1_;
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               _loc1_.document = this;
               if(_loc2_ || _loc3_)
               {
               }
            }
            §§goto(addr135);
         }
         §§goto(addr130);
      }
      
      private function _PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib10_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            addr69:
            this.residentIcon = _loc1_;
            if(_loc3_ || Boolean(_loc1_))
            {
               addr79:
               BindingManager.executeBindings(this,"residentIcon",this.residentIcon);
            }
            §§goto(addr85);
         }
         _loc1_.id = "residentIcon";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  addr85:
                  return _loc1_;
               }
               §§goto(addr79);
            }
         }
         §§goto(addr69);
      }
      
      private function _PlayfieldItemInventoryFreeSlotSkin_BriskImageDynaLib11_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(!_loc2_)
            {
               _loc1_.height = 24;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.width = 20;
                  if(_loc2_)
                  {
                  }
                  addr82:
                  _loc1_.left = 0;
                  if(!_loc2_)
                  {
                     _loc1_.id = "departmentIcon";
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        addr97:
                        if(!_loc1_.document)
                        {
                           if(!(_loc2_ && Boolean(_loc1_)))
                           {
                              addr114:
                              _loc1_.document = this;
                              if(_loc3_)
                              {
                              }
                           }
                        }
                        this.departmentIcon = _loc1_;
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  BindingManager.executeBindings(this,"departmentIcon",this.departmentIcon);
               }
               addr72:
               _loc1_.top = 0;
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr82);
               }
               §§goto(addr97);
            }
            _loc1_.alpha = 0.5;
            if(!_loc2_)
            {
               _loc1_.visible = false;
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr114);
            }
            _loc1_.includeInLayout = false;
            if(!_loc2_)
            {
               §§goto(addr72);
            }
            §§goto(addr97);
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryFreeSlotSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc3_ && _loc1_))
         {
            §§pop().§§slot[1] = [];
            if(!_loc3_)
            {
               §§push(§§newactivation());
               if(_loc3_ && _loc1_)
               {
               }
               addr70:
               return §§pop().§§slot[1];
               addr69:
            }
            addr68:
            §§goto(addr69);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(_loc2_ || Boolean(this))
         {
            §§pop()[0] = new Binding(this,function():Boolean
            {
               return !improvementGroup.visible;
            },null,"_PlayfieldItemInventoryFreeSlotSkin_HGroup3.visible");
            §§goto(addr68);
         }
         §§goto(addr70);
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._41846797blockedGroup = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"blockedGroup",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(param1)))
            {
               §§goto(addr59);
            }
         }
         addr67:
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
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._262472981departmentIcon = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(this))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"departmentIcon",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get improvementGroup() : HGroup
      {
         return this._922505399improvementGroup;
      }
      
      public function set improvementGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._922505399improvementGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._922505399improvementGroup = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementGroup",_loc2_,param1));
            }
         }
         addr68:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._911601987improvementSlot1 = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementSlot1",_loc2_,param1));
            }
         }
         addr50:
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
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._911601986improvementSlot2 = param1;
                  if(_loc4_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementSlot2",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr59);
            }
         }
         addr67:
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
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._911601985improvementSlot3 = param1;
                  if(!_loc4_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementSlot3",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get itemAmountLabel() : LocaLabel
      {
         return this._1376040855itemAmountLabel;
      }
      
      public function set itemAmountLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1376040855itemAmountLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1376040855itemAmountLabel = param1;
                  if(_loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemAmountLabel",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               §§goto(addr60);
            }
         }
         addr68:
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
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1295462561itemBackground = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemBackground",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(param1))
            {
               §§goto(addr65);
            }
         }
         addr73:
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
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._2116181862itemGfx = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemGfx",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get previewGroup() : Group
      {
         return this._1384890473previewGroup;
      }
      
      public function set previewGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1384890473previewGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1384890473previewGroup = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"previewGroup",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get residentIcon() : BriskImageDynaLib
      {
         return this._311765527residentIcon;
      }
      
      public function set residentIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._311765527residentIcon;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._311765527residentIcon = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"residentIcon",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     §§goto(addr55);
                  }
               }
            }
         }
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
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(_loc2_))
               {
               }
            }
            §§goto(addr67);
         }
         this._288785898residentIconGroup = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"residentIconGroup",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get slotBg() : BriskImageDynaLib
      {
         return this._899454237slotBg;
      }
      
      public function set slotBg(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._899454237slotBg;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._899454237slotBg = param1;
                  if(_loc4_ || Boolean(param1))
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slotBg",_loc2_,param1));
         addr68:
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
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_ && _loc3_)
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
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr73:
      }
   }
}

