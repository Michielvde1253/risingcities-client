package net.bigpoint.cityrama.view.schoolBook.ui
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
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.cityrama.view.schoolBook.ProfessionalTraitUnlockMiniLayerVo;
   import net.bigpoint.cityrama.view.schoolBook.ui.components.SpecialistSlotComponent;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class ProfessionalTraitUnlockMiniLayer extends MiniLayerWindow implements IBindingClient
   {
      public static const EVENT_ACCEPT:String = "EVENT_ACCEPT";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc2_)
      {
         EVENT_ACCEPT = "EVENT_ACCEPT";
         if(_loc2_)
         {
         }
         §§goto(addr49);
      }
      
      private static var _skinParts:Object = {
         "moveArea":false,
         "sparkle":false,
         "closeButton":false,
         "controlBarGroup":false,
         "attentionSign":false,
         "contentGroup":false,
         "titleDisplay":false
      };
      
      addr49:
      
      public var _ProfessionalTraitUnlockMiniLayer_BriskImageDynaLib2:BriskImageDynaLib;
      
      private var _1480909402acceptButton:MultistateButton;
      
      private var _1664451042layerText:LocaLabel;
      
      private var _273241018mainGroup:VGroup;
      
      private var _119892632minilayerFlavor:LocaLabel;
      
      private var _1795780411professionalSlot:SpecialistSlotComponent;
      
      private var _1276265099traitGfx:BriskImageDynaLib;
      
      private var _909898843traitText:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ProfessionalTraitUnlockMiniLayerVo;
      
      private var _dirty:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ProfessionalTraitUnlockMiniLayer()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(_loc3_ || Boolean(this))
         {
            §§push(null);
            if(_loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                  }
                  addr86:
                  §§pop().§§slot[1] = this._ProfessionalTraitUnlockMiniLayer_bindingsSetup();
                  if(!_loc4_)
                  {
                     §§push(§§newactivation());
                     if(!_loc4_)
                     {
                        §§pop().§§slot[2] = [];
                        if(_loc3_ || _loc2_)
                        {
                           addr105:
                           §§push(§§newactivation());
                           if(!_loc4_)
                           {
                              addr108:
                              §§pop().§§slot[3] = this;
                              if(!_loc4_)
                              {
                                 if(_watcherSetupUtil == null)
                                 {
                                    if(_loc3_ || _loc3_)
                                    {
                                    }
                                    addr150:
                                    §§push(§§newactivation());
                                    if(!(_loc4_ && _loc2_))
                                    {
                                       §§pop().§§slot[5]["init"](null);
                                       if(_loc3_)
                                       {
                                       }
                                       addr220:
                                       this.mxmlContentFactory = new DeferredInstanceFromFunction(this._ProfessionalTraitUnlockMiniLayer_Array1_c);
                                       if(_loc3_ || Boolean(this))
                                       {
                                          addr233:
                                          this.addEventListener("creationComplete",this.___ProfessionalTraitUnlockMiniLayer_MiniLayerWindow1_creationComplete);
                                          if(_loc3_ || Boolean(this))
                                          {
                                          }
                                          addr249:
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
                                                      if(_loc4_ && _loc2_)
                                                      {
                                                         break;
                                                      }
                                                      §§push(§§newactivation());
                                                      if(_loc3_ || Boolean(this))
                                                      {
                                                         §§push(§§pop().§§slot[4]);
                                                         if(!_loc4_)
                                                         {
                                                            §§push(uint(§§pop() + 1));
                                                            if(_loc3_ || _loc3_)
                                                            {
                                                               §§push(§§newactivation());
                                                               if(_loc3_)
                                                               {
                                                                  §§pop().§§slot[4] = §§pop();
                                                                  if(_loc4_)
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
                                       §§push(§§newactivation());
                                    }
                                    §§pop().§§slot[4] = 0;
                                    §§goto(addr249);
                                 }
                              }
                              _watcherSetupUtil.setup(this,function(param1:String):*
                              {
                                 return target[param1];
                              },function(param1:String):*
                              {
                                 return ProfessionalTraitUnlockMiniLayer[param1];
                              },bindings,watchers);
                              if(_loc3_)
                              {
                                 mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                 if(_loc4_ && _loc1_)
                                 {
                                 }
                                 §§goto(addr249);
                              }
                           }
                        }
                     }
                     addr131:
                     §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_schoolBook_ui_ProfessionalTraitUnlockMiniLayerWatcherSetupUtil");
                     if(_loc3_ || Boolean(this))
                     {
                        §§goto(addr150);
                     }
                     §§goto(addr233);
                  }
                  mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                  if(_loc4_)
                  {
                  }
                  §§goto(addr220);
               }
               §§push(§§newactivation());
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr131);
               }
               §§goto(addr150);
            }
            addr36:
            §§pop().§§slot[5] = §§pop();
            if(!_loc4_)
            {
               this.mx_internal::_bindings = [];
               if(_loc3_ || Boolean(this))
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!_loc4_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc3_)
                        {
                           super();
                           if(_loc3_ || _loc2_)
                           {
                              mx_internal::_document = this;
                              if(_loc3_)
                              {
                                 §§push(§§newactivation());
                                 if(!_loc4_)
                                 {
                                    §§goto(addr86);
                                 }
                                 §§goto(addr108);
                              }
                           }
                        }
                        §§goto(addr233);
                     }
                     §§goto(addr220);
                  }
                  §§goto(addr105);
               }
            }
            §§goto(addr108);
         }
         §§goto(addr36);
         §§push(null);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            ProfessionalTraitUnlockMiniLayer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(this))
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
         if(_loc2_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      public function set data(param1:ProfessionalTraitUnlockMiniLayerVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!RandomUtilities.isEqual(this._data,param1))
            {
               if(!(_loc2_ && Boolean(param1)))
               {
                  this._data = param1;
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
            }
            §§goto(addr65);
         }
         this._dirty = true;
         if(_loc3_ || Boolean(this))
         {
            invalidateProperties();
         }
         addr65:
      }
      
      override protected function commitProperties() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:* = null;
         var _loc2_:* = null;
         if(_loc4_)
         {
            super.commitProperties();
            if(_loc4_)
            {
               §§push(this._dirty);
               if(_loc4_)
               {
                  §§push(§§pop());
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     if(§§pop())
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
                  §§pop();
                  if(_loc4_ || Boolean(this))
                  {
                     addr210:
                     §§push(this._data);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§push(§§pop());
                     }
                     §§push(this._data.amount);
                     if(_loc4_ || _loc3_)
                     {
                        §§push(§§pop() * 100);
                     }
                     §§pop().amount = §§pop();
                     if(!(_loc3_ && Boolean(_loc2_)))
                     {
                        addr230:
                        §§push(this.layerText);
                        §§push(§§findproperty(getString));
                        §§push("rcl.miniLayer.traitunlock");
                        §§push("rcl.miniLayer.traitunlock.text.");
                        if(_loc4_)
                        {
                           §§push(_loc1_);
                           if(!(_loc3_ && Boolean(_loc1_)))
                           {
                              §§push(§§pop() + §§pop());
                              if(_loc4_)
                              {
                                 §§push(§§pop() + ".");
                                 if(_loc4_)
                                 {
                                 }
                                 addr260:
                                 §§pop().text = §§pop().getString(§§pop(),§§pop(),[this._data.name,this._data.amount]);
                                 addr258:
                                 if(_loc4_ || Boolean(this))
                                 {
                                 }
                              }
                           }
                           addr257:
                           §§goto(addr258);
                           §§push(§§pop() + §§pop());
                        }
                        §§push(this._data);
                        if(_loc4_)
                        {
                           §§goto(addr257);
                           §§push(§§pop().traitLocaleId);
                        }
                        §§goto(addr260);
                     }
                     this.minilayerFlavor.text = getString("rcl.miniLayer.traitunlock","rcl.miniLayer.traitunlock.flavour");
                     if(_loc4_ || Boolean(_loc2_))
                     {
                     }
                  }
                  §§goto(addr305);
               }
               if(§§pop())
               {
                  if(_loc4_ || Boolean(this))
                  {
                     this._dirty = false;
                     if(_loc4_)
                     {
                        this.professionalSlot.data = this._data;
                        if(!_loc3_)
                        {
                           §§push(this._data);
                           if(_loc4_)
                           {
                              if(§§pop().gender)
                              {
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    §§push("male");
                                    if(_loc3_ && Boolean(_loc1_))
                                    {
                                    }
                                 }
                              }
                              else
                              {
                                 §§push("female");
                              }
                              §§push(§§pop());
                              if(_loc4_ || Boolean(_loc1_))
                              {
                                 _loc1_ = §§pop();
                                 if(_loc4_)
                                 {
                                 }
                              }
                              addr193:
                              _loc2_ = §§pop();
                              if(_loc3_ && _loc3_)
                              {
                              }
                           }
                           §§goto(addr210);
                        }
                        §§push(this.traitText);
                        §§push(§§findproperty(getString));
                        §§push("rcl.education.characteristics");
                        §§push("rcl.education.characteristics.name.capital.");
                        if(!_loc3_)
                        {
                           §§push(§§pop() + this._data.traitLocaleId);
                        }
                        §§pop().text = §§pop().getString(§§pop(),§§pop());
                        if(_loc4_)
                        {
                           §§push(§§findproperty(getString));
                           §§push("rcl.miniLayer.traitunlock");
                           §§push("rcl.miniLayer.traitunlock.text.");
                           if(_loc4_ || Boolean(_loc1_))
                           {
                              §§push(_loc1_);
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§push(§§pop() + §§pop());
                                 if(_loc3_)
                                 {
                                 }
                                 addr182:
                                 addr184:
                                 §§push(§§pop().getString(§§pop(),§§pop(),[this._data.name,this._data.amount]));
                                 if(_loc4_)
                                 {
                                    §§goto(addr193);
                                 }
                                 if(§§pop().indexOf("%") != -1)
                                 {
                                    if(_loc4_)
                                    {
                                       §§goto(addr210);
                                       §§push(this._data);
                                    }
                                 }
                                 §§goto(addr230);
                              }
                              addr181:
                              §§goto(addr182);
                              §§push(§§pop() + §§pop());
                           }
                           §§push(§§pop() + ".");
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§push(this._data);
                              if(!(_loc3_ && Boolean(_loc1_)))
                              {
                                 §§goto(addr181);
                                 §§push(§§pop().traitLocaleId);
                              }
                              §§goto(addr184);
                           }
                           §§goto(addr182);
                        }
                     }
                     §§goto(addr210);
                  }
               }
               §§goto(addr305);
            }
            §§goto(addr182);
            §§push(_loc2_);
         }
         §§push(this.traitGfx);
         §§push("trait_");
         if(!_loc3_)
         {
            §§push(§§pop() + this._data.traitGfxId);
         }
         §§pop().dynaBmpSourceName = §§pop();
         addr305:
      }
      
      private function onCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this.title = getString("rcl.miniLayer.traitunlock","rcl.miniLayer.traitunlock.title.capital");
            if(_loc3_)
            {
               this.acceptButton.label = getString("rcl.miniLayer.traitunlock","rcl.miniLayer.traitunlock.button.accept");
            }
         }
      }
      
      private function onAcceptClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            dispatchEvent(new Event(EVENT_ACCEPT));
         }
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_Array1_c() : Array
      {
         return [this._ProfessionalTraitUnlockMiniLayer_VGroup1_i(),this._ProfessionalTraitUnlockMiniLayer_BriskImageDynaLib4_c()];
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_)
                  {
                     _loc1_.verticalAlign = "middle";
                     if(_loc3_)
                     {
                     }
                  }
                  addr71:
                  _loc1_.gap = -5;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr147);
               }
               §§goto(addr131);
            }
            _loc1_.mxmlContent = [this._ProfessionalTraitUnlockMiniLayer_HGroup1_c(),this._ProfessionalTraitUnlockMiniLayer_HGroup2_c(),this._ProfessionalTraitUnlockMiniLayer_Group4_c(),this._ProfessionalTraitUnlockMiniLayer_HGroup4_c()];
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.id = "mainGroup";
               if(_loc2_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  addr131:
                  this.mainGroup = _loc1_;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     addr141:
                     BindingManager.executeBindings(this,"mainGroup",this.mainGroup);
                  }
                  §§goto(addr147);
               }
               addr147:
               return _loc1_;
            }
            §§goto(addr141);
         }
         _loc1_.paddingTop = -20;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr71);
         }
         §§goto(addr141);
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 90;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.height = 40;
               if(_loc3_)
               {
               }
               §§goto(addr47);
            }
         }
         _loc1_.verticalAlign = "middle";
         if(_loc3_)
         {
            addr47:
            _loc1_.horizontalAlign = "center";
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._ProfessionalTraitUnlockMiniLayer_LocaLabel1_i()];
               if(!(_loc2_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               addr76:
               _loc1_.document = this;
            }
            return _loc1_;
         }
         §§goto(addr76);
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 80;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.styleName = "miniLayerFlavourText";
               if(!_loc3_)
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.id = "minilayerFlavor";
                     if(_loc2_ || _loc3_)
                     {
                     }
                     §§goto(addr104);
                  }
                  addr83:
                  _loc1_.document = this;
                  if(!(_loc3_ && _loc3_))
                  {
                     addr93:
                     this.minilayerFlavor = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr104);
               }
               BindingManager.executeBindings(this,"minilayerFlavor",this.minilayerFlavor);
               §§goto(addr104);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr83);
            }
            addr104:
            return _loc1_;
         }
         §§goto(addr93);
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            addr62:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr75);
         }
         _loc1_.verticalAlign = "middle";
         if(!_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || Boolean(this))
            {
            }
            addr75:
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._ProfessionalTraitUnlockMiniLayer_Group1_c(),this._ProfessionalTraitUnlockMiniLayer_Group2_c()];
         if(_loc2_)
         {
         }
         §§goto(addr62);
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.mxmlContent = [this._ProfessionalTraitUnlockMiniLayer_SpecialistSlotComponent1_i(),this._ProfessionalTraitUnlockMiniLayer_BriskImageDynaLib1_c()];
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr60);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr60:
         return _loc1_;
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_SpecialistSlotComponent1_i() : SpecialistSlotComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SpecialistSlotComponent = new SpecialistSlotComponent();
         if(_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
               _loc1_.id = "professionalSlot";
               if(_loc2_ || Boolean(this))
               {
               }
               addr63:
               this.professionalSlot = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr74);
            }
            §§goto(addr68);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               addr68:
               BindingManager.executeBindings(this,"professionalSlot",this.professionalSlot);
               §§goto(addr74);
            }
            addr74:
            return _loc1_;
         }
         §§goto(addr63);
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "postit_tape_top";
               if(_loc3_ && _loc2_)
               {
               }
            }
            addr73:
            _loc1_.document = this;
            §§goto(addr76);
         }
         _loc1_.width = 80;
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
            }
            addr76:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               §§goto(addr73);
            }
         }
         §§goto(addr73);
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.mxmlContent = [this._ProfessionalTraitUnlockMiniLayer_Group3_c(),this._ProfessionalTraitUnlockMiniLayer_VGroup2_c()];
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr60);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr60:
         return _loc1_;
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._ProfessionalTraitUnlockMiniLayer_BriskImageDynaLib2_i(),this._ProfessionalTraitUnlockMiniLayer_BriskMCDynaLib1_c(),this._ProfessionalTraitUnlockMiniLayer_BriskMCDynaLib2_c()];
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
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
      
      private function _ProfessionalTraitUnlockMiniLayer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.id = "_ProfessionalTraitUnlockMiniLayer_BriskImageDynaLib2";
            if(!(_loc3_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr73);
               }
            }
            _loc1_.document = this;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr73);
         }
         this._ProfessionalTraitUnlockMiniLayer_BriskImageDynaLib2 = _loc1_;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr73);
         }
         addr73:
         BindingManager.executeBindings(this,"_ProfessionalTraitUnlockMiniLayer_BriskImageDynaLib2",this._ProfessionalTraitUnlockMiniLayer_BriskImageDynaLib2);
         return _loc1_;
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.dynaMCSourceName = "stickytape_left";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.width = 20;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr79:
                  _loc1_.left = -4;
                  if(!_loc2_)
                  {
                     addr84:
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
         }
         _loc1_.height = 106;
         if(_loc3_)
         {
            _loc1_.verticalCenter = 0;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr79);
            }
         }
         §§goto(addr84);
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_BriskMCDynaLib2_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaMCSourceName = "stickytape_right";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.width = 20;
                  if(_loc3_)
                  {
                  }
                  addr89:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        addr99:
                        _loc1_.document = this;
                     }
                  }
               }
            }
            _loc1_.height = 106;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.verticalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.right = -2;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr89);
            }
            §§goto(addr99);
         }
         return _loc1_;
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || _loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  _loc1_.height = 140;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc2_)
                     {
                        _loc1_.verticalCenter = 0;
                        if(_loc2_)
                        {
                           _loc1_.paddingTop = 10;
                           if(_loc2_ || _loc3_)
                           {
                           }
                        }
                        addr122:
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                              addr127:
                              _loc1_.document = this;
                           }
                        }
                     }
                  }
                  _loc1_.paddingBottom = 10;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               _loc1_.gap = 10;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.paddingLeft = 10;
                  if(_loc2_)
                  {
                     _loc1_.paddingRight = 10;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                     §§goto(addr127);
                  }
               }
               §§goto(addr122);
            }
            §§goto(addr130);
         }
         _loc1_.mxmlContent = [this._ProfessionalTraitUnlockMiniLayer_LocaLabel2_i(),this._ProfessionalTraitUnlockMiniLayer_HGroup3_c()];
         if(!_loc3_)
         {
            §§goto(addr122);
         }
         addr130:
         return _loc1_;
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.styleName = "miniLayerFlavourText";
            if(_loc2_)
            {
               _loc1_.maxWidth = 300;
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr89);
            }
            _loc1_.id = "layerText";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ || _loc3_)
                     {
                     }
                     §§goto(addr89);
                  }
               }
            }
         }
         this.layerText = _loc1_;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            BindingManager.executeBindings(this,"layerText",this.layerText);
         }
         addr89:
         return _loc1_;
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
            }
            §§goto(addr65);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._ProfessionalTraitUnlockMiniLayer_BriskImageDynaLib3_i(),this._ProfessionalTraitUnlockMiniLayer_LocaLabel3_i()];
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr65);
         }
         _loc1_.document = this;
         addr65:
         return _loc1_;
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_schoolBook";
            if(!_loc3_)
            {
               _loc1_.id = "traitGfx";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr64);
                  }
               }
               §§goto(addr58);
            }
         }
         this.traitGfx = _loc1_;
         if(_loc2_)
         {
            addr58:
            BindingManager.executeBindings(this,"traitGfx",this.traitGfx);
            §§goto(addr64);
         }
         addr64:
         return _loc1_;
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.styleName = "profLevelUpSpec";
            if(_loc2_)
            {
               _loc1_.text = "";
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr58);
            }
         }
         _loc1_.id = "traitText";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr58);
               }
               §§goto(addr73);
            }
            §§goto(addr68);
         }
         addr58:
         _loc1_.document = this;
         if(_loc2_ || Boolean(_loc1_))
         {
            addr68:
            this.traitText = _loc1_;
            if(_loc2_)
            {
               addr73:
               BindingManager.executeBindings(this,"traitText",this.traitText);
            }
         }
         return _loc1_;
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.height = 13;
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._ProfessionalTraitUnlockMiniLayer_MultistateButton1_i()];
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr73);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr73);
         }
         _loc1_.document = this;
         addr73:
         return _loc1_;
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc3_)
         {
            _loc1_.label = "DEVText";
            if(!_loc3_)
            {
               _loc1_.width = 210;
               if(!_loc3_)
               {
                  _loc1_.addEventListener("click",this.__acceptButton_click);
                  if(_loc2_)
                  {
                     _loc1_.id = "acceptButton";
                     if(_loc3_)
                     {
                     }
                     §§goto(addr70);
                  }
                  addr65:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                     §§goto(addr70);
                  }
               }
               BindingManager.executeBindings(this,"acceptButton",this.acceptButton);
               §§goto(addr70);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr65);
            }
            §§goto(addr70);
         }
         addr70:
         this.acceptButton = _loc1_;
         if(_loc2_ || _loc3_)
         {
         }
         return _loc1_;
      }
      
      public function __acceptButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this.onAcceptClick(param1);
         }
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "icon_levelUp__large";
               if(_loc2_)
               {
               }
               §§goto(addr63);
            }
         }
         _loc1_.top = -60;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.left = -18;
            if(_loc3_)
            {
            }
            §§goto(addr68);
         }
         addr63:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr68:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      public function ___ProfessionalTraitUnlockMiniLayer_MiniLayerWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.onCreationComplete(param1);
         }
      }
      
      private function _ProfessionalTraitUnlockMiniLayer_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc3_)
         {
            §§pop().§§slot[1] = [];
            if(_loc2_)
            {
               §§push(§§newactivation());
               if(_loc2_ || _loc2_)
               {
               }
               addr53:
               return §§pop().§§slot[1];
               addr52:
            }
            addr51:
            §§goto(addr52);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(!_loc3_)
         {
            §§pop()[0] = new Binding(this,function():BriskDynaVo
            {
               return new BriskDynaVo("gui_popups_emergencyBook","quadrillen_levelup");
            },null,"_ProfessionalTraitUnlockMiniLayer_BriskImageDynaLib2.briskDynaVo");
            §§goto(addr51);
         }
         §§goto(addr53);
      }
      
      [Bindable(event="propertyChange")]
      public function get acceptButton() : MultistateButton
      {
         return this._1480909402acceptButton;
      }
      
      public function set acceptButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1480909402acceptButton;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1480909402acceptButton = param1;
                  if(!(_loc4_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"acceptButton",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get layerText() : LocaLabel
      {
         return this._1664451042layerText;
      }
      
      public function set layerText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1664451042layerText;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1664451042layerText = param1;
                  if(!_loc4_)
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"layerText",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainGroup() : VGroup
      {
         return this._273241018mainGroup;
      }
      
      public function set mainGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._273241018mainGroup;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._273241018mainGroup = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainGroup",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get minilayerFlavor() : LocaLabel
      {
         return this._119892632minilayerFlavor;
      }
      
      public function set minilayerFlavor(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._119892632minilayerFlavor;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._119892632minilayerFlavor = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"minilayerFlavor",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§goto(addr59);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get professionalSlot() : SpecialistSlotComponent
      {
         return this._1795780411professionalSlot;
      }
      
      public function set professionalSlot(param1:SpecialistSlotComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1795780411professionalSlot;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1795780411professionalSlot = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"professionalSlot",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get traitGfx() : BriskImageDynaLib
      {
         return this._1276265099traitGfx;
      }
      
      public function set traitGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1276265099traitGfx;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1276265099traitGfx = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"traitGfx",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get traitText() : LocaLabel
      {
         return this._909898843traitText;
      }
      
      public function set traitText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._909898843traitText;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._909898843traitText = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc4_ && Boolean(param1)))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"traitText",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
   }
}

