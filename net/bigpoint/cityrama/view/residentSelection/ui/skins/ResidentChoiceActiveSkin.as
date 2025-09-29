package net.bigpoint.cityrama.view.residentSelection.ui.skins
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
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.residentSelection.ui.components.ResidentChoiceDetailComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class ResidentChoiceActiveSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _1022398728actionButton:MultistateButton;
      
      private var _1332194002background:BriskImageDynaLib;
      
      private var _1004941354currencyIcon:BriskImageDynaLib;
      
      private var _177936123infoText:LocaLabel;
      
      private var _1259807996levelAmount:LocaLabel;
      
      private var _795895972levelFeatureButton:DynamicImageButton;
      
      private var _184876379levelGroup:HGroup;
      
      private var _1656559075levelIcon:BriskImageDynaLib;
      
      private var _239061202needFeatureButton:DynamicImageButton;
      
      private var _865336879needIcon:BriskImageDynaLib;
      
      private var _311416662residentType:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:ResidentChoiceDetailComponent;
      
      public function ResidentChoiceActiveSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_)
         {
            §§push(null);
            if(!(_loc3_ && _loc1_))
            {
               §§pop().§§slot[3] = §§pop();
               if(!(_loc3_ && _loc1_))
               {
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                  }
                  addr97:
                  §§pop().§§slot[1] = this._ResidentChoiceActiveSkin_bindingsSetup();
                  if(!_loc3_)
                  {
                     §§push(§§newactivation());
                     if(_loc4_ || _loc3_)
                     {
                        §§pop().§§slot[2] = [];
                        if(_loc4_ || _loc3_)
                        {
                        }
                        addr134:
                        if(_watcherSetupUtil == null)
                        {
                           if(!_loc3_)
                           {
                              §§push(§§newactivation());
                              if(!_loc3_)
                              {
                                 addr142:
                                 §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_residentSelection_ui_skins_ResidentChoiceActiveSkinWatcherSetupUtil");
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    §§push(§§newactivation());
                                    if(_loc4_)
                                    {
                                       addr157:
                                       §§pop().§§slot[5]["init"](null);
                                       if(_loc3_)
                                       {
                                       }
                                       addr248:
                                       states = [new State({
                                          "name":"up",
                                          "overrides":[]
                                       }),new State({
                                          "name":"normal",
                                          "overrides":[]
                                       }),new State({
                                          "name":"over",
                                          "overrides":[]
                                       }),new State({
                                          "name":"down",
                                          "overrides":[]
                                       }),new State({
                                          "name":"disabled",
                                          "overrides":[]
                                       })];
                                       if(_loc3_ && Boolean(this))
                                       {
                                       }
                                       addr297:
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
                                                   if(!(_loc4_ || _loc2_))
                                                   {
                                                      break;
                                                   }
                                                   §§push(§§newactivation());
                                                   if(_loc4_ || _loc3_)
                                                   {
                                                      §§push(§§pop().§§slot[4]);
                                                      if(!_loc3_)
                                                      {
                                                         §§push(uint(§§pop() + 1));
                                                         if(!_loc4_)
                                                         {
                                                            continue loop2;
                                                         }
                                                      }
                                                      §§push(§§newactivation());
                                                      if(!_loc3_)
                                                      {
                                                         §§pop().§§slot[4] = §§pop();
                                                         if(!(_loc4_ || _loc3_))
                                                         {
                                                            break;
                                                         }
                                                         continue loop0;
                                                      }
                                                      continue;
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
                           }
                           addr293:
                           §§push(§§newactivation());
                        }
                        _watcherSetupUtil.setup(this,function(param1:String):*
                        {
                           return target[param1];
                        },function(param1:String):*
                        {
                           return ResidentChoiceActiveSkin[param1];
                        },bindings,watchers);
                        if(_loc4_ || Boolean(this))
                        {
                        }
                        §§goto(addr297);
                     }
                     §§pop().§§slot[4] = 0;
                     §§goto(addr297);
                  }
                  addr192:
                  mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                  if(!_loc3_)
                  {
                     addr209:
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(!(_loc3_ && _loc2_))
                     {
                        this.mxmlContent = [this._ResidentChoiceActiveSkin_VGroup1_c()];
                        if(_loc3_ && _loc3_)
                        {
                        }
                        §§goto(addr297);
                     }
                     §§goto(addr248);
                  }
                  addr243:
                  this.currentState = "up";
                  if(_loc4_)
                  {
                     §§goto(addr248);
                  }
                  §§goto(addr293);
               }
               addr121:
               §§push(§§newactivation());
               if(_loc4_)
               {
                  §§pop().§§slot[3] = this;
                  if(_loc4_ || _loc2_)
                  {
                     §§goto(addr134);
                  }
                  §§goto(addr243);
               }
               §§goto(addr157);
            }
            addr42:
            §§pop().§§slot[5] = §§pop();
            if(_loc4_ || _loc3_)
            {
               this.mx_internal::_bindings = [];
               if(_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(!_loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc4_)
                        {
                        }
                        §§goto(addr209);
                     }
                     §§goto(addr293);
                  }
                  §§goto(addr192);
               }
            }
            super();
            if(_loc4_ || _loc3_)
            {
               mx_internal::_document = this;
               if(!_loc3_)
               {
                  §§push(§§newactivation());
                  if(!(_loc3_ && _loc1_))
                  {
                     §§goto(addr97);
                  }
                  §§goto(addr142);
               }
               §§goto(addr97);
            }
            §§goto(addr121);
         }
         §§goto(addr42);
         §§push(null);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            ResidentChoiceActiveSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr53);
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
         addr53:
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
      
      private function _ResidentChoiceActiveSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.percentHeight = 100;
         if(_loc2_ || _loc2_)
         {
            _loc1_.gap = -5;
            if(_loc2_ || _loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
                  §§goto(addr61);
               }
               §§goto(addr78);
            }
            addr61:
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && Boolean(this)))
            {
               addr78:
               _loc1_.mxmlContent = [this._ResidentChoiceActiveSkin_Group1_c(),this._ResidentChoiceActiveSkin_Group4_c()];
               if(!_loc3_)
               {
                  addr87:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr95);
            }
            _loc1_.document = this;
            addr95:
            return _loc1_;
         }
         §§goto(addr87);
      }
      
      private function _ResidentChoiceActiveSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.height = 286;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr61);
         }
         _loc1_.mxmlContent = [this._ResidentChoiceActiveSkin_BriskImageDynaLib1_i(),this._ResidentChoiceActiveSkin_VGroup2_c()];
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _ResidentChoiceActiveSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaBmpSourceName = "playcard_active";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaLibName = "gui_popups_resSelectionPopup";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.id = "background";
                  if(_loc3_ || Boolean(this))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && Boolean(_loc1_))
                        {
                        }
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr93);
            }
            §§goto(addr87);
         }
         this.background = _loc1_;
         if(_loc3_)
         {
            addr87:
            BindingManager.executeBindings(this,"background",this.background);
            §§goto(addr93);
         }
         addr93:
         return _loc1_;
      }
      
      private function _ResidentChoiceActiveSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.width = 155;
            if(_loc3_ && _loc2_)
            {
            }
            _loc1_.mxmlContent = [this._ResidentChoiceActiveSkin_Group2_c(),this._ResidentChoiceActiveSkin_Group3_c(),this._ResidentChoiceActiveSkin_HGroup1_c(),this._ResidentChoiceActiveSkin_HGroup5_c()];
            addr61:
            if(_loc2_)
            {
               addr81:
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr94);
            }
            §§goto(addr91);
         }
         _loc1_.top = 130;
         if(_loc2_)
         {
            _loc1_.left = 28;
            if(_loc2_)
            {
               _loc1_.gap = 0;
               if(_loc2_)
               {
                  _loc1_.bottom = 26;
                  if(_loc2_)
                  {
                     _loc1_.right = 26;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr81);
                  }
                  addr91:
                  _loc1_.document = this;
                  addr94:
                  return _loc1_;
               }
               §§goto(addr61);
            }
         }
         §§goto(addr81);
      }
      
      private function _ResidentChoiceActiveSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.height = 29;
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
               }
            }
            §§goto(addr69);
         }
         _loc1_.mxmlContent = [this._ResidentChoiceActiveSkin_LocaLabel1_i()];
         if(_loc3_ || _loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr69);
         }
         _loc1_.document = this;
         addr69:
         return _loc1_;
      }
      
      private function _ResidentChoiceActiveSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "residentName";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.verticalCenter = 2;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.id = "residentType";
                     if(_loc3_)
                     {
                     }
                     §§goto(addr85);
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
                     §§goto(addr85);
                  }
               }
            }
            §§goto(addr79);
         }
         this.residentType = _loc1_;
         if(_loc3_)
         {
            addr79:
            BindingManager.executeBindings(this,"residentType",this.residentType);
            §§goto(addr85);
         }
         addr85:
         return _loc1_;
      }
      
      private function _ResidentChoiceActiveSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.height = 38;
               if(_loc3_)
               {
               }
            }
            §§goto(addr64);
         }
         _loc1_.mxmlContent = [this._ResidentChoiceActiveSkin_LocaLabel2_i()];
         if(!(_loc2_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr64:
         return _loc1_;
      }
      
      private function _ResidentChoiceActiveSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "residentInfo";
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.maxHeight = 24;
                  if(_loc3_)
                  {
                     _loc1_.verticalCenter = 1;
                     if(_loc3_)
                     {
                        _loc1_.id = "infoText";
                        if(_loc2_ && _loc2_)
                        {
                        }
                        §§goto(addr84);
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc3_)
                     {
                     }
                     §§goto(addr84);
                  }
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr84);
         }
         this.infoText = _loc1_;
         if(_loc3_)
         {
            §§goto(addr84);
         }
         addr84:
         BindingManager.executeBindings(this,"infoText",this.infoText);
         return _loc1_;
      }
      
      private function _ResidentChoiceActiveSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.height = 40;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr63);
            }
            _loc1_.mxmlContent = [this._ResidentChoiceActiveSkin_HGroup2_c(),this._ResidentChoiceActiveSkin_HGroup4_c()];
            if(_loc3_)
            {
               §§goto(addr63);
            }
         }
         _loc1_.document = this;
         addr63:
         if(!_loc1_.document)
         {
            if(_loc2_ && _loc2_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _ResidentChoiceActiveSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_)
                  {
                  }
                  addr64:
                  _loc1_.mxmlContent = [this._ResidentChoiceActiveSkin_BriskImageDynaLib2_i(),this._ResidentChoiceActiveSkin_HGroup3_c()];
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr86);
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr86);
         }
         _loc1_.gap = 0;
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr64);
         }
         addr86:
         return _loc1_;
      }
      
      private function _ResidentChoiceActiveSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaBmpSourceName = "layer_needs_icon";
            if(!_loc3_)
            {
               _loc1_.dynaLibName = "gui_resources_icons";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.id = "needIcon";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr78);
               }
               addr68:
               _loc1_.document = this;
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr78);
               }
               §§goto(addr83);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr68);
            }
            §§goto(addr83);
         }
         addr78:
         this.needIcon = _loc1_;
         if(!_loc3_)
         {
            addr83:
            BindingManager.executeBindings(this,"needIcon",this.needIcon);
         }
         return _loc1_;
      }
      
      private function _ResidentChoiceActiveSkin_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.height = 40;
            if(_loc2_)
            {
               _loc1_.paddingTop = 2;
               if(_loc2_)
               {
               }
            }
            _loc1_.mxmlContent = [this._ResidentChoiceActiveSkin_DynamicImageButton1_i()];
            if(!(_loc3_ && _loc2_))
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
      
      private function _ResidentChoiceActiveSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.id = "needFeatureButton";
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr58);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr58:
               _loc1_.document = this;
               if(_loc2_ || _loc3_)
               {
                  addr68:
                  this.needFeatureButton = _loc1_;
                  if(!_loc3_)
                  {
                     addr73:
                     BindingManager.executeBindings(this,"needFeatureButton",this.needFeatureButton);
                  }
               }
               return _loc1_;
            }
            §§goto(addr73);
         }
         §§goto(addr68);
      }
      
      private function _ResidentChoiceActiveSkin_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr82:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr95);
               }
               §§goto(addr92);
            }
         }
         _loc1_.horizontalAlign = "right";
         if(_loc2_)
         {
            _loc1_.gap = 2;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._ResidentChoiceActiveSkin_LocaLabel3_c(),this._ResidentChoiceActiveSkin_BriskImageDynaLib3_i()];
               if(_loc2_)
               {
                  §§goto(addr82);
               }
               addr92:
               _loc1_.document = this;
               addr95:
               return _loc1_;
            }
         }
         §§goto(addr82);
      }
      
      private function _ResidentChoiceActiveSkin_LocaLabel3_c() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "residentNumbers";
            if(_loc3_ || _loc2_)
            {
               _loc1_.text = "+";
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr62:
         return _loc1_;
      }
      
      private function _ResidentChoiceActiveSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.id = "currencyIcon";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
                  addr63:
                  BindingManager.executeBindings(this,"currencyIcon",this.currencyIcon);
               }
            }
            this.currencyIcon = _loc1_;
            if(!_loc3_)
            {
               §§goto(addr63);
            }
         }
         return _loc1_;
      }
      
      private function _ResidentChoiceActiveSkin_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.height = 36;
            if(_loc2_)
            {
               _loc1_.percentWidth = 95;
               if(_loc2_)
               {
               }
               §§goto(addr65);
            }
            §§goto(addr52);
         }
         _loc1_.mxmlContent = [this._ResidentChoiceActiveSkin_HGroup6_c(),this._ResidentChoiceActiveSkin_HGroup8_i()];
         if(!_loc3_)
         {
            addr52:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr65);
         }
         addr65:
         return _loc1_;
      }
      
      private function _ResidentChoiceActiveSkin_HGroup6_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ && _loc3_)
               {
               }
               addr87:
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr100);
            }
            §§goto(addr97);
         }
         _loc1_.percentWidth = 100;
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.gap = 0;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._ResidentChoiceActiveSkin_BriskImageDynaLib4_i(),this._ResidentChoiceActiveSkin_HGroup7_c()];
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr87);
               }
            }
            §§goto(addr87);
         }
         addr97:
         _loc1_.document = this;
         addr100:
         return _loc1_;
      }
      
      private function _ResidentChoiceActiveSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_resSelectionPopup";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "icon_buildinglevel";
               if(_loc2_)
               {
                  _loc1_.id = "levelIcon";
                  if(!(_loc3_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && Boolean(this)))
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                           §§goto(addr84);
                        }
                     }
                  }
               }
               §§goto(addr78);
            }
         }
         this.levelIcon = _loc1_;
         if(_loc2_)
         {
            addr78:
            BindingManager.executeBindings(this,"levelIcon",this.levelIcon);
            §§goto(addr84);
         }
         addr84:
         return _loc1_;
      }
      
      private function _ResidentChoiceActiveSkin_HGroup7_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.height = 40;
            if(!_loc2_)
            {
               _loc1_.paddingTop = 2;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr69);
            }
            addr66:
            _loc1_.document = this;
            §§goto(addr69);
         }
         _loc1_.mxmlContent = [this._ResidentChoiceActiveSkin_DynamicImageButton2_i()];
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr69:
            return _loc1_;
         }
         §§goto(addr66);
      }
      
      private function _ResidentChoiceActiveSkin_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc2_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.verticalCenter = 25;
               if(_loc2_ && Boolean(this))
               {
               }
               addr52:
               _loc1_.enabled = false;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr89);
            }
            addr62:
            _loc1_.id = "levelFeatureButton";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr89);
            }
            _loc1_.document = this;
            if(!(_loc2_ && Boolean(this)))
            {
               addr89:
               this.levelFeatureButton = _loc1_;
               if(_loc3_ || _loc3_)
               {
                  addr99:
                  BindingManager.executeBindings(this,"levelFeatureButton",this.levelFeatureButton);
               }
               return _loc1_;
            }
            §§goto(addr99);
         }
         _loc1_.visible = false;
         if(_loc3_)
         {
            §§goto(addr52);
         }
         §§goto(addr62);
      }
      
      private function _ResidentChoiceActiveSkin_HGroup8_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || _loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.horizontalAlign = "right";
                  if(_loc3_)
                  {
                     _loc1_.percentHeight = 100;
                     if(!_loc2_)
                     {
                        _loc1_.mxmlContent = [this._ResidentChoiceActiveSkin_LocaLabel4_i()];
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                  }
               }
               _loc1_.id = "levelGroup";
               if(_loc2_)
               {
               }
               §§goto(addr117);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr101);
         }
         _loc1_.document = this;
         if(!(_loc2_ && _loc2_))
         {
            addr101:
            this.levelGroup = _loc1_;
            if(_loc3_ || _loc3_)
            {
               addr111:
               BindingManager.executeBindings(this,"levelGroup",this.levelGroup);
            }
            addr117:
            return _loc1_;
         }
         §§goto(addr111);
      }
      
      private function _ResidentChoiceActiveSkin_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc3_)
         {
            _loc1_.styleName = "residentNumbers";
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr46);
         }
         _loc1_.id = "levelAmount";
         if(!_loc3_)
         {
            addr46:
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  addr51:
                  _loc1_.document = this;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr84);
               }
            }
            this.levelAmount = _loc1_;
            if(_loc2_ || _loc3_)
            {
               BindingManager.executeBindings(this,"levelAmount",this.levelAmount);
            }
            addr84:
            return _loc1_;
         }
         §§goto(addr51);
      }
      
      private function _ResidentChoiceActiveSkin_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
            }
            §§goto(addr64);
         }
         _loc1_.mxmlContent = [this._ResidentChoiceActiveSkin_MultistateButton1_i()];
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr64:
         return _loc1_;
      }
      
      private function _ResidentChoiceActiveSkin_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc3_)
         {
            _loc1_.width = 205;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.enabled = true;
               if(_loc2_)
               {
                  _loc1_.id = "actionButton";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                  }
                  addr78:
                  this.actionButton = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
               BindingManager.executeBindings(this,"actionButton",this.actionButton);
            }
            _loc1_.document = this;
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr78);
            }
         }
         return _loc1_;
      }
      
      private function _ResidentChoiceActiveSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(_loc2_)
         {
            §§pop().§§slot[1] = [];
            if(_loc2_ || _loc1_)
            {
               §§push(§§newactivation());
               if(_loc2_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(!_loc3_)
                  {
                     §§pop()[0] = new Binding(this,function():String
                     {
                        var _loc1_:* = getStyle("infoTooltip");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"levelFeatureButton.toolTip");
                  }
                  §§goto(addr53);
               }
            }
            §§push(§§newactivation());
         }
         addr53:
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get actionButton() : MultistateButton
      {
         return this._1022398728actionButton;
      }
      
      public function set actionButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1022398728actionButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     addr54:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"actionButton",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1022398728actionButton = param1;
         if(_loc3_)
         {
            §§goto(addr48);
         }
         §§goto(addr54);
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
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1332194002background = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"background",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get currencyIcon() : BriskImageDynaLib
      {
         return this._1004941354currencyIcon;
      }
      
      public function set currencyIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1004941354currencyIcon;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1004941354currencyIcon = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"currencyIcon",_loc2_,param1));
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get infoText() : LocaLabel
      {
         return this._177936123infoText;
      }
      
      public function set infoText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._177936123infoText;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._177936123infoText = param1;
                  if(_loc3_)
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoText",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get levelAmount() : LocaLabel
      {
         return this._1259807996levelAmount;
      }
      
      public function set levelAmount(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1259807996levelAmount;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"levelAmount",_loc2_,param1));
                  }
               }
            }
            §§goto(addr72);
         }
         this._1259807996levelAmount = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            §§goto(addr53);
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get levelFeatureButton() : DynamicImageButton
      {
         return this._795895972levelFeatureButton;
      }
      
      public function set levelFeatureButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._795895972levelFeatureButton;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._795895972levelFeatureButton = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || _loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"levelFeatureButton",_loc2_,param1));
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get levelGroup() : HGroup
      {
         return this._184876379levelGroup;
      }
      
      public function set levelGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._184876379levelGroup;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._184876379levelGroup = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"levelGroup",_loc2_,param1));
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get levelIcon() : BriskImageDynaLib
      {
         return this._1656559075levelIcon;
      }
      
      public function set levelIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1656559075levelIcon;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1656559075levelIcon = param1;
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
            }
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"levelIcon",_loc2_,param1));
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get needFeatureButton() : DynamicImageButton
      {
         return this._239061202needFeatureButton;
      }
      
      public function set needFeatureButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._239061202needFeatureButton;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
            }
            §§goto(addr78);
         }
         this._239061202needFeatureButton = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
            }
            §§goto(addr78);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"needFeatureButton",_loc2_,param1));
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get needIcon() : BriskImageDynaLib
      {
         return this._865336879needIcon;
      }
      
      public function set needIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._865336879needIcon;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._865336879needIcon = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"needIcon",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get residentType() : LocaLabel
      {
         return this._311416662residentType;
      }
      
      public function set residentType(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._311416662residentType;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._311416662residentType = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"residentType",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     §§goto(addr60);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : ResidentChoiceDetailComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:ResidentChoiceDetailComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._213507019hostComponent = param1;
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr53);
         }
         addr67:
      }
   }
}

