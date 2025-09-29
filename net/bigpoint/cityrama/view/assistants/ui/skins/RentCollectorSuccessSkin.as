package net.bigpoint.cityrama.view.assistants.ui.skins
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
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.resources.ResourceManager;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.assistants.ui.components.RentCollectorBubbleComponent;
   import net.bigpoint.cityrama.view.assistants.ui.components.RentCollectorInfoComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class RentCollectorSuccessSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      public var _RentCollectorSuccessSkin_BriskImageDynaLib5:BriskImageDynaLib;
      
      public var _RentCollectorSuccessSkin_BriskImageDynaLib6:BriskImageDynaLib;
      
      public var _RentCollectorSuccessSkin_BriskImageDynaLib7:BriskImageDynaLib;
      
      private var _1378241396bubble:RentCollectorBubbleComponent;
      
      private var _1783636765epAmount:LocaLabel;
      
      private var _1297385352epText:LocaLabel;
      
      private var _1221270899header:LocaLabel;
      
      private var _207407736ppAmount:LocaLabel;
      
      private var _982464691ppText:LocaLabel;
      
      private var _873278107vcAmount:LocaLabel;
      
      private var _822695558vcText:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:RentCollectorInfoComponent;
      
      public function RentCollectorSuccessSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(_loc3_)
         {
            §§push(null);
            if(_loc3_)
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc3_ || _loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                     §§push(null);
                     if(_loc3_)
                     {
                     }
                     addr46:
                     §§pop().§§slot[5] = §§pop();
                     if(!(_loc4_ && Boolean(this)))
                     {
                        this.mx_internal::_bindings = [];
                        if(_loc3_)
                        {
                           this.mx_internal::_watchers = [];
                           if(!_loc4_)
                           {
                              this.mx_internal::_bindingsByDestination = {};
                              if(!_loc4_)
                              {
                                 this.mx_internal::_bindingsBeginWithWord = {};
                                 if(_loc3_ || _loc3_)
                                 {
                                    super();
                                    if(_loc3_)
                                    {
                                       mx_internal::_document = this;
                                       if(_loc4_ && _loc1_)
                                       {
                                       }
                                       addr117:
                                       §§push(§§newactivation());
                                       if(_loc4_ && _loc3_)
                                       {
                                       }
                                       addr314:
                                       §§pop().§§slot[4] = 0;
                                       addr317:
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
                                                      if(_loc4_ && Boolean(this))
                                                      {
                                                         continue loop0;
                                                      }
                                                      §§push(§§newactivation());
                                                      if(!_loc3_)
                                                      {
                                                         continue loop1;
                                                      }
                                                      §§push(§§pop().§§slot[4]);
                                                      if(!(_loc3_ || _loc1_))
                                                      {
                                                         break;
                                                      }
                                                      §§push(uint(§§pop() + 1));
                                                      if(!(_loc3_ || _loc2_))
                                                      {
                                                         break;
                                                      }
                                                      §§push(§§newactivation());
                                                      if(!(_loc3_ || _loc1_))
                                                      {
                                                         continue;
                                                      }
                                                      §§pop().§§slot[4] = §§pop();
                                                      if(_loc3_)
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
                                 }
                                 addr200:
                                 if(_watcherSetupUtil == null)
                                 {
                                    if(_loc3_)
                                    {
                                    }
                                    addr265:
                                    this.minHeight = 90;
                                    if(_loc3_)
                                    {
                                       this.mxmlContent = [this._RentCollectorSuccessSkin_Group1_c()];
                                       if(!(_loc4_ && _loc3_))
                                       {
                                          addr282:
                                          this.currentState = "normal";
                                          if(_loc4_)
                                          {
                                          }
                                       }
                                       addr287:
                                       this.addEventListener("creationComplete",this.___RentCollectorSuccessSkin_SparkSkin1_creationComplete);
                                       if(_loc4_)
                                       {
                                       }
                                       §§goto(addr317);
                                    }
                                    addr313:
                                    §§goto(addr314);
                                    §§push(§§newactivation());
                                 }
                                 _watcherSetupUtil.setup(this,function(param1:String):*
                                 {
                                    return target[param1];
                                 },function(param1:String):*
                                 {
                                    return RentCollectorSuccessSkin[param1];
                                 },bindings,watchers);
                                 if(_loc4_)
                                 {
                                 }
                                 §§goto(addr314);
                              }
                              §§push(§§newactivation());
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§pop().§§slot[1] = this._RentCollectorSuccessSkin_bindingsSetup();
                                 if(_loc4_ && _loc2_)
                                 {
                                 }
                              }
                              §§goto(addr117);
                           }
                        }
                        states = [new State({
                           "name":"normal",
                           "overrides":[]
                        }),new State({
                           "name":"disabled",
                           "overrides":[]
                        })];
                        if(_loc3_)
                        {
                           §§goto(addr313);
                        }
                        §§goto(addr117);
                     }
                     §§push(§§newactivation());
                     if(_loc3_)
                     {
                        §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_assistants_ui_skins_RentCollectorSuccessSkinWatcherSetupUtil");
                        if(!_loc4_)
                        {
                           addr168:
                           §§push(§§newactivation());
                           if(_loc4_ && _loc3_)
                           {
                           }
                           §§goto(addr117);
                        }
                        §§goto(addr282);
                     }
                     §§pop().§§slot[5]["init"](null);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§goto(addr200);
                     }
                     §§goto(addr313);
                  }
                  §§pop().§§slot[2] = [];
                  if(_loc3_ || _loc3_)
                  {
                     §§push(§§newactivation());
                     if(_loc4_ && Boolean(this))
                     {
                     }
                     §§goto(addr117);
                  }
                  addr255:
                  this.width = 250;
                  if(_loc3_ || _loc2_)
                  {
                     §§goto(addr265);
                  }
                  §§goto(addr117);
               }
               mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
               if(!(_loc4_ && Boolean(this)))
               {
                  mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§goto(addr255);
                  }
                  §§goto(addr117);
               }
               §§goto(addr287);
            }
            §§pop().§§slot[3] = §§pop();
            if(!_loc4_)
            {
               §§push(§§newactivation());
               if(_loc3_)
               {
                  §§goto(addr46);
                  §§push(null);
               }
               §§goto(addr117);
            }
            §§goto(addr168);
         }
         §§pop().§§slot[3] = this;
         if(!(_loc4_ && _loc2_))
         {
            §§goto(addr200);
         }
         §§goto(addr282);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            RentCollectorSuccessSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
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
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.vcText.text = ResourceManager.getInstance().getString(String("rcl.misc.resources"),String("rcl.misc.resources.virtualcurrency"));
            if(!(_loc2_ && _loc2_))
            {
               this.ppText.text = ResourceManager.getInstance().getString(String("rcl.misc.resources"),String("rcl.misc.resources.productionpoints"));
               if(_loc2_ && _loc2_)
               {
               }
            }
            this.epText.text = ResourceManager.getInstance().getString(String("rcl.misc.resources"),String("rcl.misc.resources.educationpoints"));
         }
      }
      
      private function _RentCollectorSuccessSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
            }
            _loc1_.mxmlContent = [this._RentCollectorSuccessSkin_Group2_c()];
            if(_loc3_)
            {
            }
            §§goto(addr63);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.document = this;
            }
         }
         addr63:
         return _loc1_;
      }
      
      private function _RentCollectorSuccessSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.mxmlContent = [this._RentCollectorSuccessSkin_RentCollectorBubbleComponent1_i(),this._RentCollectorSuccessSkin_HGroup1_c(),this._RentCollectorSuccessSkin_BriskImageDynaLib4_c(),this._RentCollectorSuccessSkin_HGroup2_c(),this._RentCollectorSuccessSkin_VGroup1_c()];
               if(_loc3_)
               {
               }
               §§goto(addr66);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _RentCollectorSuccessSkin_RentCollectorBubbleComponent1_i() : RentCollectorBubbleComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:RentCollectorBubbleComponent = new RentCollectorBubbleComponent();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.bottom = 0;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.right = 0;
                  if(_loc3_)
                  {
                     _loc1_.id = "bubble";
                     if(_loc3_ || _loc3_)
                     {
                     }
                     §§goto(addr100);
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr100);
                  }
                  §§goto(addr84);
               }
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
                  addr84:
                  this.bubble = _loc1_;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr100);
               }
            }
         }
         BindingManager.executeBindings(this,"bubble",this.bubble);
         addr100:
         return _loc1_;
      }
      
      private function _RentCollectorSuccessSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.gap = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.left = 5;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.right = 15;
                  if(!_loc2_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_)
                     {
                     }
                  }
                  addr90:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                        addr100:
                        _loc1_.document = this;
                     }
                  }
               }
               addr62:
               _loc1_.top = 9;
               if(!_loc2_)
               {
                  addr67:
                  _loc1_.height = 30;
                  if(!_loc2_)
                  {
                     _loc1_.mxmlContent = [this._RentCollectorSuccessSkin_BriskImageDynaLib1_c(),this._RentCollectorSuccessSkin_BriskImageDynaLib2_c(),this._RentCollectorSuccessSkin_BriskImageDynaLib3_c()];
                     if(_loc3_)
                     {
                        §§goto(addr90);
                     }
                  }
               }
               §§goto(addr100);
            }
            return _loc1_;
         }
         _loc1_.verticalAlign = "middle";
         if(!_loc2_)
         {
            §§goto(addr62);
         }
         §§goto(addr67);
      }
      
      private function _RentCollectorSuccessSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr48);
         }
         _loc1_.dynaBmpSourceName = "quest_blueheadline_left";
         if(!_loc3_)
         {
            addr48:
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               addr53:
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr66);
            }
            _loc1_.document = this;
            addr66:
            return _loc1_;
         }
         §§goto(addr53);
      }
      
      private function _RentCollectorSuccessSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_middle";
               if(_loc2_ && _loc2_)
               {
               }
               addr69:
               _loc1_.document = this;
               §§goto(addr72);
            }
            addr59:
            _loc1_.percentHeight = 100;
            if(!_loc2_)
            {
               §§goto(addr64);
            }
            §§goto(addr69);
         }
         _loc1_.percentWidth = 90;
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr59);
         }
         addr64:
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
            }
         }
         addr72:
         return _loc1_;
      }
      
      private function _RentCollectorSuccessSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_right";
               if(_loc3_)
               {
               }
               §§goto(addr72);
            }
         }
         _loc1_.percentHeight = 100;
         if(_loc3_ || _loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr72:
         return _loc1_;
      }
      
      private function _RentCollectorSuccessSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "infolayer_icon_attention";
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.left = -8;
                  if(_loc2_)
                  {
                     _loc1_.top = -10;
                     if(_loc3_)
                     {
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _RentCollectorSuccessSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.left = 5;
            if(_loc3_)
            {
               _loc1_.top = 11;
               if(_loc3_)
               {
                  _loc1_.right = 10;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr62);
               }
            }
            _loc1_.height = 30;
            if(_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc2_ && Boolean(this)))
               {
                  addr62:
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr91);
               }
               addr81:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     addr91:
                     _loc1_.document = this;
                     return _loc1_;
                  }
               }
               §§goto(addr62);
            }
         }
         _loc1_.mxmlContent = [this._RentCollectorSuccessSkin_LocaLabel1_i()];
         if(!_loc2_)
         {
            §§goto(addr81);
         }
         §§goto(addr62);
      }
      
      private function _RentCollectorSuccessSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "eventName";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.maxWidth = 170;
               if(_loc2_ || _loc2_)
               {
               }
               addr56:
               _loc1_.id = "header";
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr93);
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               §§goto(addr93);
            }
            this.header = _loc1_;
            if(_loc2_)
            {
               §§goto(addr93);
            }
            addr93:
            BindingManager.executeBindings(this,"header",this.header);
            return _loc1_;
         }
         _loc1_.maxDisplayedLines = 2;
         if(_loc3_)
         {
         }
         §§goto(addr56);
      }
      
      private function _RentCollectorSuccessSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.left = 5;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.right = 15;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr107);
            }
            _loc1_.mxmlContent = [this._RentCollectorSuccessSkin_HGroup3_c(),this._RentCollectorSuccessSkin_HGroup4_c(),this._RentCollectorSuccessSkin_HGroup5_c(),this._RentCollectorSuccessSkin_Group3_c()];
            addr82:
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr107);
            }
            §§goto(addr117);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.paddingTop = 50;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.minHeight = 30;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr107);
               }
               §§goto(addr117);
            }
            §§goto(addr82);
         }
         addr107:
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               addr117:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _RentCollectorSuccessSkin_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 85;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr84);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.horizontalAlign = "center";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.mxmlContent = [this._RentCollectorSuccessSkin_LocaLabel2_i(),this._RentCollectorSuccessSkin_LocaLabel3_i(),this._RentCollectorSuccessSkin_BriskImageDynaLib5_i()];
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr84);
         }
         addr84:
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _RentCollectorSuccessSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "residentialCycleTextLeft";
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.id = "vcText";
                  if(_loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
               this.vcText = _loc1_;
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr85);
         }
         BindingManager.executeBindings(this,"vcText",this.vcText);
         addr85:
         return _loc1_;
      }
      
      private function _RentCollectorSuccessSkin_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc3_)
         {
            _loc1_.styleName = "residentialCycleText";
            if(_loc3_)
            {
            }
            addr68:
            this.vcAmount = _loc1_;
            if(_loc2_)
            {
               BindingManager.executeBindings(this,"vcAmount",this.vcAmount);
            }
            §§goto(addr79);
         }
         _loc1_.id = "vcAmount";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ && _loc3_)
               {
               }
               addr79:
               return _loc1_;
            }
            §§goto(addr68);
         }
         _loc1_.document = this;
         if(_loc2_ || _loc3_)
         {
         }
         §§goto(addr68);
      }
      
      private function _RentCollectorSuccessSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "layer_cc_icon_small";
               if(!_loc3_)
               {
                  _loc1_.id = "_RentCollectorSuccessSkin_BriskImageDynaLib5";
                  if(_loc3_)
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr79);
            }
            this._RentCollectorSuccessSkin_BriskImageDynaLib5 = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr79);
         }
         BindingManager.executeBindings(this,"_RentCollectorSuccessSkin_BriskImageDynaLib5",this._RentCollectorSuccessSkin_BriskImageDynaLib5);
         addr79:
         return _loc1_;
      }
      
      private function _RentCollectorSuccessSkin_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 85;
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.mxmlContent = [this._RentCollectorSuccessSkin_LocaLabel4_i(),this._RentCollectorSuccessSkin_LocaLabel5_i(),this._RentCollectorSuccessSkin_BriskImageDynaLib6_i()];
                     if(_loc3_)
                     {
                     }
                     §§goto(addr78);
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         addr78:
         return _loc1_;
      }
      
      private function _RentCollectorSuccessSkin_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "residentialCycleTextLeft";
            if(_loc2_)
            {
            }
            §§goto(addr69);
         }
         _loc1_.percentWidth = 100;
         if(!_loc2_)
         {
            _loc1_.id = "ppText";
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr79);
               }
            }
            §§goto(addr69);
         }
         addr69:
         this.ppText = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
            addr79:
            BindingManager.executeBindings(this,"ppText",this.ppText);
         }
         return _loc1_;
      }
      
      private function _RentCollectorSuccessSkin_LocaLabel5_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc3_)
         {
            _loc1_.styleName = "residentialCycleText";
            if(_loc2_)
            {
            }
            §§goto(addr41);
         }
         _loc1_.id = "ppAmount";
         if(_loc2_)
         {
            addr41:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr53:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr74);
               }
            }
            this.ppAmount = _loc1_;
            if(_loc2_ || _loc2_)
            {
               BindingManager.executeBindings(this,"ppAmount",this.ppAmount);
            }
            addr74:
            return _loc1_;
         }
         §§goto(addr53);
      }
      
      private function _RentCollectorSuccessSkin_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "pp_icon_small";
               if(_loc3_ || Boolean(this))
               {
               }
            }
            _loc1_.id = "_RentCollectorSuccessSkin_BriskImageDynaLib6";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                     addr89:
                     BindingManager.executeBindings(this,"_RentCollectorSuccessSkin_BriskImageDynaLib6",this._RentCollectorSuccessSkin_BriskImageDynaLib6);
                  }
               }
            }
            §§goto(addr95);
         }
         this._RentCollectorSuccessSkin_BriskImageDynaLib6 = _loc1_;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr89);
         }
         addr95:
         return _loc1_;
      }
      
      private function _RentCollectorSuccessSkin_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 85;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.verticalAlign = "middle";
               if(!_loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr72);
            }
            §§goto(addr64);
         }
         _loc1_.mxmlContent = [this._RentCollectorSuccessSkin_LocaLabel6_i(),this._RentCollectorSuccessSkin_LocaLabel7_i(),this._RentCollectorSuccessSkin_BriskImageDynaLib7_i()];
         if(!_loc3_)
         {
            addr64:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr69:
                  _loc1_.document = this;
               }
            }
            addr72:
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _RentCollectorSuccessSkin_LocaLabel6_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "residentialCycleTextLeft";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
               }
               §§goto(addr64);
            }
            addr52:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  addr64:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                     addr69:
                     this.epText = _loc1_;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        addr79:
                        BindingManager.executeBindings(this,"epText",this.epText);
                     }
                  }
                  return _loc1_;
               }
               §§goto(addr79);
            }
            §§goto(addr69);
         }
         _loc1_.id = "epText";
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr52);
         }
         §§goto(addr79);
      }
      
      private function _RentCollectorSuccessSkin_LocaLabel7_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.styleName = "residentialCycleText";
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr41);
         }
         _loc1_.id = "epAmount";
         if(_loc2_)
         {
            addr41:
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr73);
            }
            this.epAmount = _loc1_;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr73);
         }
         addr73:
         BindingManager.executeBindings(this,"epAmount",this.epAmount);
         return _loc1_;
      }
      
      private function _RentCollectorSuccessSkin_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "ep_icon_small";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.id = "_RentCollectorSuccessSkin_BriskImageDynaLib7";
                  if(_loc3_ || Boolean(this))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                        §§goto(addr90);
                     }
                  }
               }
               §§goto(addr84);
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr84);
         }
         this._RentCollectorSuccessSkin_BriskImageDynaLib7 = _loc1_;
         if(!(_loc2_ && Boolean(this)))
         {
            addr84:
            BindingManager.executeBindings(this,"_RentCollectorSuccessSkin_BriskImageDynaLib7",this._RentCollectorSuccessSkin_BriskImageDynaLib7);
            §§goto(addr90);
         }
         addr90:
         return _loc1_;
      }
      
      private function _RentCollectorSuccessSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.height = 5;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      public function ___RentCollectorSuccessSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      private function _RentCollectorSuccessSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc2_ && Boolean(this)))
         {
            §§pop().§§slot[1] = [];
            if(_loc3_ || _loc3_)
            {
               §§push(§§newactivation());
               if(_loc3_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_)
                  {
                     §§push(0);
                     if(_loc3_ || Boolean(this))
                     {
                        §§pop()[§§pop()] = new Binding(this,function():Boolean
                        {
                           return vcAmount.visible;
                        },null,"vcText.visible");
                        if(_loc2_)
                        {
                        }
                        addr265:
                        §§push(§§newactivation());
                        if(!_loc2_)
                        {
                           addr268:
                           §§push(§§pop().§§slot[1]);
                           if(!(_loc2_ && Boolean(this)))
                           {
                              addr276:
                              §§push(9);
                              if(_loc3_ || _loc2_)
                              {
                                 addr284:
                                 §§pop()[§§pop()] = new Binding(this,function():Boolean
                                 {
                                    return epAmount.includeInLayout;
                                 },null,"epText.includeInLayout");
                                 if(_loc3_ || Boolean(this))
                                 {
                                    addr298:
                                    §§push(§§newactivation());
                                    if(!_loc2_)
                                    {
                                       addr301:
                                       §§push(§§pop().§§slot[1]);
                                       if(_loc3_ || _loc1_)
                                       {
                                          addr309:
                                          §§push(10);
                                          if(!_loc2_)
                                          {
                                             addr312:
                                             §§pop()[§§pop()] = new Binding(this,function():Boolean
                                             {
                                                return epAmount.visible;
                                             },null,"_RentCollectorSuccessSkin_BriskImageDynaLib7.visible");
                                             if(_loc3_ || _loc2_)
                                             {
                                             }
                                             addr347:
                                             §§push(§§newactivation());
                                          }
                                       }
                                    }
                                 }
                                 §§push(§§newactivation());
                                 if(_loc3_)
                                 {
                                 }
                              }
                              addr340:
                              §§pop()[§§pop()] = new Binding(this,function():Boolean
                              {
                                 return epAmount.includeInLayout;
                              },null,"_RentCollectorSuccessSkin_BriskImageDynaLib7.includeInLayout");
                              §§goto(addr347);
                           }
                        }
                        §§goto(addr349);
                     }
                     addr101:
                     §§pop()[§§pop()] = new Binding(this,function():Boolean
                     {
                        return vcAmount.visible;
                     },null,"_RentCollectorSuccessSkin_BriskImageDynaLib5.visible");
                     if(!_loc2_)
                     {
                        §§push(§§newactivation());
                        if(!_loc2_)
                        {
                           §§push(§§pop().§§slot[1]);
                           if(_loc3_ || _loc1_)
                           {
                              §§push(3);
                              if(_loc3_)
                              {
                                 §§pop()[§§pop()] = new Binding(this,function():Boolean
                                 {
                                    return vcAmount.includeInLayout;
                                 },null,"_RentCollectorSuccessSkin_BriskImageDynaLib5.includeInLayout");
                                 if(!(_loc2_ && _loc1_))
                                 {
                                    §§push(§§newactivation());
                                    if(!_loc2_)
                                    {
                                       §§push(§§pop().§§slot[1]);
                                       if(_loc3_)
                                       {
                                          §§push(4);
                                          if(!_loc2_)
                                          {
                                             §§pop()[§§pop()] = new Binding(this,function():Boolean
                                             {
                                                return ppAmount.visible;
                                             },null,"ppText.visible");
                                             if(_loc3_)
                                             {
                                                §§push(§§newactivation());
                                                if(!_loc2_)
                                                {
                                                   §§push(§§pop().§§slot[1]);
                                                   if(!(_loc2_ && Boolean(this)))
                                                   {
                                                      §§push(5);
                                                      if(!_loc2_)
                                                      {
                                                         §§pop()[§§pop()] = new Binding(this,function():Boolean
                                                         {
                                                            return ppAmount.includeInLayout;
                                                         },null,"ppText.includeInLayout");
                                                         if(_loc3_)
                                                         {
                                                            §§push(§§newactivation());
                                                            if(_loc3_)
                                                            {
                                                               §§goto(addr189);
                                                            }
                                                         }
                                                      }
                                                      §§goto(addr340);
                                                   }
                                                   addr220:
                                                   §§push(7);
                                                   if(!(_loc2_ && _loc1_))
                                                   {
                                                      §§pop()[§§pop()] = new Binding(this,function():Boolean
                                                      {
                                                         return ppAmount.includeInLayout;
                                                      },null,"_RentCollectorSuccessSkin_BriskImageDynaLib6.includeInLayout");
                                                      if(!(_loc2_ && _loc3_))
                                                      {
                                                         addr242:
                                                         §§push(§§newactivation());
                                                         if(_loc3_ || _loc2_)
                                                         {
                                                            addr250:
                                                            §§push(§§pop().§§slot[1]);
                                                            if(_loc3_)
                                                            {
                                                               §§push(8);
                                                               if(!_loc2_)
                                                               {
                                                                  §§pop()[§§pop()] = new Binding(this,function():Boolean
                                                                  {
                                                                     return epAmount.visible;
                                                                  },null,"epText.visible");
                                                                  if(!_loc2_)
                                                                  {
                                                                     §§goto(addr265);
                                                                  }
                                                               }
                                                            }
                                                         }
                                                         §§goto(addr301);
                                                      }
                                                   }
                                                }
                                                §§goto(addr265);
                                             }
                                             §§goto(addr312);
                                          }
                                          §§goto(addr284);
                                       }
                                       §§goto(addr309);
                                    }
                                    addr217:
                                    §§push(§§pop().§§slot[1]);
                                    if(_loc3_)
                                    {
                                       §§goto(addr220);
                                    }
                                    §§goto(addr265);
                                 }
                                 §§goto(addr298);
                              }
                              addr200:
                              §§pop()[§§pop()] = new Binding(this,function():Boolean
                              {
                                 return ppAmount.visible;
                              },null,"_RentCollectorSuccessSkin_BriskImageDynaLib6.visible");
                              if(_loc2_)
                              {
                              }
                              §§goto(addr242);
                           }
                        }
                     }
                     §§push(§§newactivation());
                     if(_loc3_ || _loc2_)
                     {
                        §§goto(addr217);
                     }
                     §§goto(addr250);
                  }
                  addr339:
                  §§goto(addr340);
                  §§push(11);
               }
               §§push(§§pop().§§slot[1]);
               if(_loc3_)
               {
                  §§goto(addr339);
               }
               §§goto(addr265);
            }
            §§push(§§newactivation());
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr268);
         }
         §§push(§§pop().§§slot[1]);
         if(_loc3_)
         {
            §§push(1);
            if(!_loc2_)
            {
               §§pop()[§§pop()] = new Binding(this,function():Boolean
               {
                  return vcAmount.includeInLayout;
               },null,"vcText.includeInLayout");
               if(_loc3_ || _loc1_)
               {
                  §§push(§§newactivation());
                  if(!_loc2_)
                  {
                     §§push(§§pop().§§slot[1]);
                     if(_loc3_)
                     {
                        §§push(2);
                        if(_loc2_ && _loc1_)
                        {
                        }
                        §§goto(addr200);
                     }
                     §§goto(addr276);
                  }
                  addr189:
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_ || _loc2_)
                  {
                     addr197:
                     §§push(6);
                     if(_loc2_)
                     {
                     }
                     §§goto(addr312);
                  }
                  addr349:
                  return §§pop().§§slot[1];
               }
               §§goto(addr242);
            }
            §§goto(addr101);
         }
         §§goto(addr197);
      }
      
      [Bindable(event="propertyChange")]
      public function get bubble() : RentCollectorBubbleComponent
      {
         return this._1378241396bubble;
      }
      
      public function set bubble(param1:RentCollectorBubbleComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1378241396bubble;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr73);
         }
         this._1378241396bubble = param1;
         if(!(_loc3_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bubble",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get epAmount() : LocaLabel
      {
         return this._1783636765epAmount;
      }
      
      public function set epAmount(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1783636765epAmount;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1783636765epAmount = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"epAmount",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get epText() : LocaLabel
      {
         return this._1297385352epText;
      }
      
      public function set epText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1297385352epText;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._1297385352epText = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"epText",_loc2_,param1));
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1221270899header = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"header",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     §§goto(addr55);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get ppAmount() : LocaLabel
      {
         return this._207407736ppAmount;
      }
      
      public function set ppAmount(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._207407736ppAmount;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
            }
            §§goto(addr67);
         }
         this._207407736ppAmount = param1;
         if(!(_loc4_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"ppAmount",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get ppText() : LocaLabel
      {
         return this._982464691ppText;
      }
      
      public function set ppText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._982464691ppText;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._982464691ppText = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"ppText",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get vcAmount() : LocaLabel
      {
         return this._873278107vcAmount;
      }
      
      public function set vcAmount(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._873278107vcAmount;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._873278107vcAmount = param1;
                  if(!(_loc4_ && Boolean(param1)))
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"vcAmount",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get vcText() : LocaLabel
      {
         return this._822695558vcText;
      }
      
      public function set vcText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._822695558vcText;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"vcText",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._822695558vcText = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(param1))
               {
                  §§goto(addr54);
               }
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : RentCollectorInfoComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:RentCollectorInfoComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
         addr67:
      }
   }
}

