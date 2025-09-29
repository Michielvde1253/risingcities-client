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
   
   public class ResidentChoiceInactiveSkin extends SparkSkin implements IBindingClient, IStateClient2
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
      
      private var _3327275lock:BriskImageDynaLib;
      
      private var _239061202needFeatureButton:DynamicImageButton;
      
      private var _865336879needIcon:BriskImageDynaLib;
      
      private var _311416662residentType:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:ResidentChoiceDetailComponent;
      
      public function ResidentChoiceInactiveSkin()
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
            if(_loc4_ || _loc1_)
            {
               §§pop().§§slot[3] = §§pop();
               if(!_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                  }
                  addr106:
                  §§pop().§§slot[2] = [];
                  if(_loc4_ || _loc1_)
                  {
                     §§push(§§newactivation());
                     if(!_loc3_)
                     {
                        §§pop().§§slot[3] = this;
                        if(!_loc3_)
                        {
                           addr124:
                           if(_watcherSetupUtil == null)
                           {
                              if(_loc3_)
                              {
                              }
                              addr144:
                              §§push(§§newactivation());
                              if(!_loc3_)
                              {
                                 §§pop().§§slot[5]["init"](null);
                                 addr147:
                                 if(_loc4_)
                                 {
                                 }
                                 addr223:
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
                                 addr272:
                                 if(_loc4_ || Boolean(this))
                                 {
                                    addr268:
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
                                             if(_loc3_ && _loc3_)
                                             {
                                                break;
                                             }
                                             §§push(§§newactivation());
                                             if(_loc4_)
                                             {
                                                §§push(§§pop().§§slot[4]);
                                                if(!_loc3_)
                                                {
                                                   §§push(uint(§§pop() + 1));
                                                   if(!(_loc3_ && _loc1_))
                                                   {
                                                      §§push(§§newactivation());
                                                      if(_loc4_)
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
                           }
                           addr166:
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return ResidentChoiceInactiveSkin[param1];
                           },bindings,watchers);
                           if(_loc4_)
                           {
                              addr177:
                              mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                              if(_loc4_)
                              {
                              }
                              §§goto(addr268);
                           }
                           addr211:
                           this.mxmlContent = [this._ResidentChoiceInactiveSkin_VGroup1_c()];
                           if(_loc4_)
                           {
                           }
                           §§goto(addr268);
                        }
                        addr194:
                        mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                        if(!_loc3_)
                        {
                           §§goto(addr211);
                        }
                        §§goto(addr272);
                     }
                     addr269:
                     §§pop().§§slot[4] = 0;
                     §§goto(addr272);
                  }
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                     §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_residentSelection_ui_skins_ResidentChoiceInactiveSkinWatcherSetupUtil");
                     if(_loc4_ || _loc1_)
                     {
                        §§goto(addr144);
                     }
                     §§goto(addr223);
                  }
                  §§goto(addr147);
               }
               this.currentState = "up";
               if(!_loc3_)
               {
                  §§goto(addr147);
               }
               §§goto(addr268);
            }
            addr37:
            §§pop().§§slot[5] = §§pop();
            if(!_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(_loc4_ || _loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(!_loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!(_loc3_ && _loc1_))
                        {
                           super();
                           if(_loc4_ || _loc3_)
                           {
                              mx_internal::_document = this;
                              if(!_loc3_)
                              {
                                 §§push(§§newactivation());
                                 if(!(_loc3_ && _loc1_))
                                 {
                                    §§pop().§§slot[1] = this._ResidentChoiceInactiveSkin_bindingsSetup();
                                    if(!_loc3_)
                                    {
                                       §§push(§§newactivation());
                                       if(!_loc3_)
                                       {
                                          §§goto(addr106);
                                       }
                                       §§goto(addr147);
                                    }
                                    §§goto(addr177);
                                 }
                                 §§goto(addr269);
                              }
                           }
                           §§goto(addr147);
                        }
                        §§goto(addr268);
                     }
                     §§goto(addr166);
                  }
                  §§goto(addr194);
               }
               §§goto(addr124);
            }
            §§goto(addr147);
         }
         §§goto(addr37);
         §§push(null);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            ResidentChoiceInactiveSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                     return;
                  }
               }
            }
            §§goto(addr49);
         }
         this.__moduleFactoryInitialized = true;
         addr49:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      private function _ResidentChoiceInactiveSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr61);
         }
         _loc1_.percentHeight = 100;
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.gap = -5;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr61:
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || Boolean(this))
               {
                  addr71:
                  _loc1_.verticalAlign = "middle";
                  if(!_loc3_)
                  {
                     _loc1_.mxmlContent = [this._ResidentChoiceInactiveSkin_Group1_c(),this._ResidentChoiceInactiveSkin_Group4_c()];
                     if(_loc2_)
                     {
                        addr92:
                        if(!_loc1_.document)
                        {
                           if(_loc3_ && Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
                  _loc1_.document = this;
               }
               return _loc1_;
            }
            §§goto(addr71);
         }
         §§goto(addr92);
      }
      
      private function _ResidentChoiceInactiveSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc3_)
         {
            _loc1_.height = 286;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.mxmlContent = [this._ResidentChoiceInactiveSkin_BriskImageDynaLib1_i(),this._ResidentChoiceInactiveSkin_VGroup2_c()];
               if(_loc3_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _ResidentChoiceInactiveSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaBmpSourceName = "playcard_active";
            if(!_loc2_)
            {
               _loc1_.dynaLibName = "gui_popups_resSelectionPopup";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.id = "background";
                  if(_loc2_)
                  {
                  }
                  addr60:
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr87:
                  BindingManager.executeBindings(this,"background",this.background);
               }
               addr77:
               this.background = _loc1_;
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr87);
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr60);
               }
            }
            §§goto(addr77);
         }
         return _loc1_;
      }
      
      private function _ResidentChoiceInactiveSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.width = 155;
            if(_loc3_)
            {
               _loc1_.top = 130;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.left = 28;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.gap = 0;
                     if(!_loc2_)
                     {
                        _loc1_.bottom = 26;
                        if(_loc3_)
                        {
                        }
                        _loc1_.mxmlContent = [this._ResidentChoiceInactiveSkin_Group2_c(),this._ResidentChoiceInactiveSkin_Group3_c(),this._ResidentChoiceInactiveSkin_HGroup1_c(),this._ResidentChoiceInactiveSkin_HGroup5_c()];
                        addr72:
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                     }
                     _loc1_.right = 26;
                     if(!_loc2_)
                     {
                        §§goto(addr72);
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr110);
         }
         _loc1_.document = this;
         addr110:
         return _loc1_;
      }
      
      private function _ResidentChoiceInactiveSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.height = 29;
            if(_loc3_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.percentWidth = 100;
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.mxmlContent = [this._ResidentChoiceInactiveSkin_LocaLabel1_i()];
            if(_loc3_ || Boolean(_loc1_))
            {
               addr61:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     addr71:
                     _loc1_.document = this;
                  }
               }
               return _loc1_;
            }
         }
         §§goto(addr71);
      }
      
      private function _ResidentChoiceInactiveSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "residentName";
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.verticalCenter = 2;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.id = "residentType";
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     addr89:
                     BindingManager.executeBindings(this,"residentType",this.residentType);
                  }
                  addr74:
                  _loc1_.document = this;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr89);
               }
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr74);
                  }
               }
            }
            this.residentType = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr89);
            }
         }
         return _loc1_;
      }
      
      private function _ResidentChoiceInactiveSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr54);
         }
         _loc1_.height = 38;
         if(!(_loc2_ && _loc2_))
         {
            addr54:
            _loc1_.mxmlContent = [this._ResidentChoiceInactiveSkin_LocaLabel2_i()];
            if(_loc3_ || Boolean(this))
            {
               addr66:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr74);
            }
            _loc1_.document = this;
            addr74:
            return _loc1_;
         }
         §§goto(addr66);
      }
      
      private function _ResidentChoiceInactiveSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc2_)
         {
            _loc1_.styleName = "residentInfo";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
                  _loc1_.maxHeight = 24;
                  if(_loc2_)
                  {
                     _loc1_.verticalCenter = 1;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr99);
                  }
                  addr83:
                  this.infoText = _loc1_;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr99);
               }
               §§goto(addr93);
            }
            _loc1_.id = "infoText";
            if(_loc2_)
            {
            }
            §§goto(addr83);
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
            addr93:
            BindingManager.executeBindings(this,"infoText",this.infoText);
            addr99:
            return _loc1_;
         }
         §§goto(addr83);
      }
      
      private function _ResidentChoiceInactiveSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.height = 40;
            if(_loc3_)
            {
            }
            §§goto(addr44);
         }
         _loc1_.percentWidth = 100;
         if(!_loc2_)
         {
            addr44:
            _loc1_.mxmlContent = [this._ResidentChoiceInactiveSkin_HGroup2_c(),this._ResidentChoiceInactiveSkin_HGroup4_c()];
            if(_loc3_ || Boolean(_loc1_))
            {
               addr58:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr66);
            }
            _loc1_.document = this;
            addr66:
            return _loc1_;
         }
         §§goto(addr58);
      }
      
      private function _ResidentChoiceInactiveSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentHeight = 100;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc3_)
                  {
                     _loc1_.gap = 0;
                     if(_loc2_)
                     {
                        _loc1_.mxmlContent = [this._ResidentChoiceInactiveSkin_BriskImageDynaLib2_i(),this._ResidentChoiceInactiveSkin_HGroup3_c()];
                        if(_loc2_)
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
               }
               §§goto(addr85);
            }
         }
         _loc1_.document = this;
         addr85:
         return _loc1_;
      }
      
      private function _ResidentChoiceInactiveSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaBmpSourceName = "layer_needs_icon";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaLibName = "gui_resources_icons";
               if(!_loc2_)
               {
                  _loc1_.id = "needIcon";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr79);
               }
            }
            addr69:
            this.needIcon = _loc1_;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               addr79:
               BindingManager.executeBindings(this,"needIcon",this.needIcon);
               return _loc1_;
            }
         }
         §§goto(addr69);
      }
      
      private function _ResidentChoiceInactiveSkin_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.height = 40;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.paddingTop = 2;
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr73);
            }
            _loc1_.mxmlContent = [this._ResidentChoiceInactiveSkin_DynamicImageButton1_i()];
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr73);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr73:
         return _loc1_;
      }
      
      private function _ResidentChoiceInactiveSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc3_ || _loc3_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(!_loc2_)
            {
               _loc1_.id = "needFeatureButton";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     §§goto(addr74);
                  }
               }
            }
            §§goto(addr69);
         }
         _loc1_.document = this;
         if(!(_loc2_ && _loc3_))
         {
            addr69:
            this.needFeatureButton = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr74);
         }
         addr74:
         BindingManager.executeBindings(this,"needFeatureButton",this.needFeatureButton);
         return _loc1_;
      }
      
      private function _ResidentChoiceInactiveSkin_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
            }
            §§goto(addr41);
         }
         _loc1_.percentHeight = 100;
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               addr41:
               _loc1_.horizontalAlign = "right";
               if(!_loc3_)
               {
                  addr46:
                  _loc1_.gap = 2;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.mxmlContent = [this._ResidentChoiceInactiveSkin_LocaLabel3_c(),this._ResidentChoiceInactiveSkin_BriskImageDynaLib3_i()];
                     if(_loc3_)
                     {
                     }
                     §§goto(addr85);
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr85);
               }
               _loc1_.document = this;
               §§goto(addr85);
            }
            addr85:
            return _loc1_;
         }
         §§goto(addr46);
      }
      
      private function _ResidentChoiceInactiveSkin_LocaLabel3_c() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.styleName = "residentNumbers";
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr59);
         }
         _loc1_.text = "+";
         if(_loc3_ || _loc2_)
         {
            §§goto(addr59);
         }
         addr59:
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _ResidentChoiceInactiveSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.id = "currencyIcon";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr68);
               }
               §§goto(addr58);
            }
         }
         _loc1_.document = this;
         if(!(_loc3_ && _loc2_))
         {
            addr58:
            this.currencyIcon = _loc1_;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr68);
         }
         addr68:
         BindingManager.executeBindings(this,"currencyIcon",this.currencyIcon);
         return _loc1_;
      }
      
      private function _ResidentChoiceInactiveSkin_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.height = 36;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.percentWidth = 95;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._ResidentChoiceInactiveSkin_HGroup6_c(),this._ResidentChoiceInactiveSkin_HGroup8_i()];
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr68);
            }
         }
         addr68:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ResidentChoiceInactiveSkin_HGroup6_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                     _loc1_.gap = 0;
                     if(_loc3_)
                     {
                     }
                     addr73:
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               _loc1_.mxmlContent = [this._ResidentChoiceInactiveSkin_BriskImageDynaLib4_i(),this._ResidentChoiceInactiveSkin_HGroup7_c()];
               if(!_loc2_)
               {
                  §§goto(addr73);
               }
            }
            §§goto(addr81);
         }
         _loc1_.document = this;
         addr81:
         return _loc1_;
      }
      
      private function _ResidentChoiceInactiveSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_resSelectionPopup";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "icon_buildinglevel";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.id = "levelIcon";
                  if(_loc2_)
                  {
                  }
                  addr89:
                  BindingManager.executeBindings(this,"levelIcon",this.levelIcon);
               }
               §§goto(addr95);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr95);
               }
            }
         }
         this.levelIcon = _loc1_;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr89);
         }
         addr95:
         return _loc1_;
      }
      
      private function _ResidentChoiceInactiveSkin_HGroup7_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.height = 40;
            if(!_loc3_)
            {
               _loc1_.paddingTop = 2;
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr73);
            }
            _loc1_.mxmlContent = [this._ResidentChoiceInactiveSkin_DynamicImageButton2_i()];
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr73);
            }
         }
         _loc1_.document = this;
         addr73:
         return _loc1_;
      }
      
      private function _ResidentChoiceInactiveSkin_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc3_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(_loc3_ || _loc3_)
            {
               _loc1_.verticalCenter = 25;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.enabled = false;
                  if(!_loc2_)
                  {
                     _loc1_.visible = false;
                     if(_loc3_ || _loc2_)
                     {
                     }
                     addr72:
                     if(!_loc1_.document)
                     {
                        if(!(_loc2_ && _loc2_))
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     this.levelFeatureButton = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr105);
               }
            }
            §§goto(addr99);
         }
         _loc1_.id = "levelFeatureButton";
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr72);
         }
         addr99:
         BindingManager.executeBindings(this,"levelFeatureButton",this.levelFeatureButton);
         addr105:
         return _loc1_;
      }
      
      private function _ResidentChoiceInactiveSkin_HGroup8_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.horizontalAlign = "right";
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  addr92:
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  addr102:
                  this.levelGroup = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr113);
               }
               addr61:
               _loc1_.gap = 2;
               if(!_loc3_)
               {
                  addr66:
                  _loc1_.mxmlContent = [this._ResidentChoiceInactiveSkin_VGroup3_c(),this._ResidentChoiceInactiveSkin_LocaLabel4_i()];
                  if(_loc2_)
                  {
                     _loc1_.id = "levelGroup";
                     if(_loc3_ && _loc2_)
                     {
                     }
                     addr113:
                     return _loc1_;
                  }
                  §§goto(addr92);
               }
               §§goto(addr102);
            }
            BindingManager.executeBindings(this,"levelGroup",this.levelGroup);
            §§goto(addr92);
         }
         _loc1_.percentHeight = 100;
         if(_loc2_ || _loc3_)
         {
            §§goto(addr61);
         }
         §§goto(addr66);
      }
      
      private function _ResidentChoiceInactiveSkin_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.paddingBottom = 2;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._ResidentChoiceInactiveSkin_BriskImageDynaLib5_i()];
               if(_loc2_)
               {
               }
            }
            §§goto(addr46);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr46:
         return _loc1_;
      }
      
      private function _ResidentChoiceInactiveSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "lock_blue";
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               addr57:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
               this.lock = _loc1_;
               if(_loc3_)
               {
                  BindingManager.executeBindings(this,"lock",this.lock);
               }
            }
            _loc1_.id = "lock";
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr57);
         }
         return _loc1_;
      }
      
      private function _ResidentChoiceInactiveSkin_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "residentNumbers";
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr42);
         }
         _loc1_.id = "levelAmount";
         if(_loc3_)
         {
            §§goto(addr42);
         }
         addr42:
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr80);
         }
         this.levelAmount = _loc1_;
         if(_loc3_)
         {
            BindingManager.executeBindings(this,"levelAmount",this.levelAmount);
         }
         addr80:
         return _loc1_;
      }
      
      private function _ResidentChoiceInactiveSkin_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.mxmlContent = [this._ResidentChoiceInactiveSkin_MultistateButton1_i()];
               if(!(_loc2_ && _loc2_))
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
         }
         return _loc1_;
      }
      
      private function _ResidentChoiceInactiveSkin_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.width = 205;
            if(!_loc2_)
            {
               _loc1_.enabled = false;
               if(!_loc2_)
               {
                  _loc1_.id = "actionButton";
                  if(_loc2_)
                  {
                  }
                  addr59:
                  _loc1_.document = this;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     addr69:
                     this.actionButton = _loc1_;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr80);
                  }
               }
            }
            BindingManager.executeBindings(this,"actionButton",this.actionButton);
            addr80:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr59);
            }
         }
         §§goto(addr69);
      }
      
      private function _ResidentChoiceInactiveSkin_bindingsSetup() : Array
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
               if(_loc3_ && _loc2_)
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
         if(_loc2_)
         {
            §§pop()[0] = new Binding(this,function():String
            {
               var _loc1_:* = getStyle("infoTooltip");
               return _loc1_ == undefined ? null : String(_loc1_);
            },null,"levelFeatureButton.toolTip");
            §§goto(addr51);
         }
         §§goto(addr53);
      }
      
      [Bindable(event="propertyChange")]
      public function get actionButton() : MultistateButton
      {
         return this._1022398728actionButton;
      }
      
      public function set actionButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1022398728actionButton;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this._1022398728actionButton = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"actionButton",_loc2_,param1));
         addr68:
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
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr67);
         }
         this._1332194002background = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"background",_loc2_,param1));
         addr67:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1004941354currencyIcon = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"currencyIcon",_loc2_,param1));
            }
         }
         addr67:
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
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._177936123infoText = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoText",_loc2_,param1));
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get levelAmount() : LocaLabel
      {
         return this._1259807996levelAmount;
      }
      
      public function set levelAmount(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1259807996levelAmount;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1259807996levelAmount = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"levelAmount",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get levelFeatureButton() : DynamicImageButton
      {
         return this._795895972levelFeatureButton;
      }
      
      public function set levelFeatureButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._795895972levelFeatureButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"levelFeatureButton",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._795895972levelFeatureButton = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            addr63:
            return;
         }
         §§goto(addr55);
      }
      
      [Bindable(event="propertyChange")]
      public function get levelGroup() : HGroup
      {
         return this._184876379levelGroup;
      }
      
      public function set levelGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._184876379levelGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._184876379levelGroup = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"levelGroup",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get levelIcon() : BriskImageDynaLib
      {
         return this._1656559075levelIcon;
      }
      
      public function set levelIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1656559075levelIcon;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1656559075levelIcon = param1;
                  if(_loc4_)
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"levelIcon",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get lock() : BriskImageDynaLib
      {
         return this._3327275lock;
      }
      
      public function set lock(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3327275lock;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._3327275lock = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(param1))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"lock",_loc2_,param1));
                  }
               }
            }
         }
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._239061202needFeatureButton = param1;
                  if(_loc4_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"needFeatureButton",_loc2_,param1));
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(param1))
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get needIcon() : BriskImageDynaLib
      {
         return this._865336879needIcon;
      }
      
      public function set needIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._865336879needIcon;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._865336879needIcon = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!_loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"needIcon",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._311416662residentType = param1;
                  if(_loc4_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"residentType",_loc2_,param1));
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : ResidentChoiceDetailComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:ResidentChoiceDetailComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr63:
      }
   }
}

