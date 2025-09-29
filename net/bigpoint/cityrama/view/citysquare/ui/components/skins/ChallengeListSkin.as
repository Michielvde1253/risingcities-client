package net.bigpoint.cityrama.view.citysquare.ui.components.skins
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
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.CustomHScrollBar;
   import net.bigpoint.cityrama.view.miniLayer.components.skins.ItemviewHbarSkin;
   import spark.components.DataGroup;
   import spark.components.List;
   import spark.layouts.HorizontalLayout;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class ChallengeListSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _385593099dataGroup:DataGroup;
      
      private var _1684366319hscrollerBar:CustomHScrollBar;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:List;
      
      public function ChallengeListSkin()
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
            if(_loc4_ || _loc3_)
            {
               §§pop().§§slot[1] = §§pop();
               if(!_loc3_)
               {
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§push(null);
                     if(_loc4_)
                     {
                        §§pop().§§slot[3] = §§pop();
                        if(!(_loc3_ && _loc2_))
                        {
                           addr136:
                           §§push(§§newactivation());
                           if(!_loc3_)
                           {
                              §§push(null);
                           }
                           §§pop().§§slot[2] = [];
                           if(_loc4_ || Boolean(this))
                           {
                              addr146:
                              §§push(§§newactivation());
                              if(_loc4_)
                              {
                                 §§pop().§§slot[3] = this;
                                 if(_loc4_)
                                 {
                                    if(_watcherSetupUtil == null)
                                    {
                                       if(!_loc3_)
                                       {
                                          §§push(§§newactivation());
                                          if(_loc4_)
                                          {
                                          }
                                          addr184:
                                          §§pop().§§slot[5]["init"](null);
                                          if(_loc4_ || Boolean(this))
                                          {
                                          }
                                       }
                                       addr266:
                                       this.blendMode = "normal";
                                       if(_loc4_ || Boolean(this))
                                       {
                                       }
                                       addr290:
                                       states = [new State({
                                          "name":"normal",
                                          "overrides":[]
                                       }),new State({
                                          "name":"disabled",
                                          "overrides":[]
                                       })];
                                       if(_loc3_ && _loc3_)
                                       {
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
                                                   if(!_loc4_)
                                                   {
                                                      break;
                                                   }
                                                   §§push(§§newactivation());
                                                   if(_loc4_)
                                                   {
                                                      §§push(§§pop().§§slot[4]);
                                                      if(_loc4_)
                                                      {
                                                         §§push(uint(§§pop() + 1));
                                                         if(!_loc3_)
                                                         {
                                                            §§push(§§newactivation());
                                                            if(_loc4_ || _loc3_)
                                                            {
                                                               §§pop().§§slot[4] = §§pop();
                                                               if(!(_loc4_ || _loc2_))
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
                                    _watcherSetupUtil.setup(this,function(param1:String):*
                                    {
                                       return target[param1];
                                    },function(param1:String):*
                                    {
                                       return ChallengeListSkin[param1];
                                    },bindings,watchers);
                                    if(_loc3_)
                                    {
                                    }
                                    §§goto(addr266);
                                 }
                                 mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                 if(_loc3_)
                                 {
                                 }
                                 addr251:
                                 this.percentHeight = 100;
                                 if(_loc4_ || _loc1_)
                                 {
                                    addr261:
                                    this.percentWidth = 100;
                                    if(_loc4_)
                                    {
                                       §§goto(addr266);
                                    }
                                    addr285:
                                    this.currentState = "normal";
                                    if(_loc4_)
                                    {
                                    }
                                 }
                                 §§goto(addr290);
                              }
                              addr315:
                              §§pop().§§slot[4] = 0;
                              §§goto(addr266);
                           }
                           addr314:
                           §§goto(addr315);
                           §§push(§§newactivation());
                        }
                        this.mxmlContent = [this._ChallengeListSkin_DataGroup1_i(),this._ChallengeListSkin_CustomHScrollBar1_i()];
                        if(_loc4_)
                        {
                           §§goto(addr285);
                        }
                        §§goto(addr314);
                     }
                  }
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_citysquare_ui_components_skins_ChallengeListSkinWatcherSetupUtil");
                  if(_loc4_ || Boolean(this))
                  {
                     §§push(§§newactivation());
                     if(!_loc3_)
                     {
                        §§goto(addr184);
                     }
                     §§goto(addr315);
                  }
               }
               mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr251);
               }
               §§goto(addr266);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc4_ || _loc2_)
            {
               this.mx_internal::_bindings = [];
               if(_loc3_ && _loc2_)
               {
               }
               addr119:
               §§push(§§newactivation());
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr315);
            }
            this.mx_internal::_watchers = [];
            if(!(_loc3_ && _loc1_))
            {
               this.mx_internal::_bindingsByDestination = {};
               if(_loc4_ || _loc2_)
               {
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(_loc4_)
                  {
                     super();
                     if(!(_loc3_ && _loc2_))
                     {
                        mx_internal::_document = this;
                        if(_loc4_)
                        {
                           §§goto(addr119);
                        }
                        addr133:
                        §§push(§§newactivation());
                        if(!_loc3_)
                        {
                           §§goto(addr136);
                        }
                        §§goto(addr315);
                     }
                  }
                  §§goto(addr261);
               }
               §§goto(addr266);
            }
            §§goto(addr146);
         }
         §§pop().§§slot[1] = this._ChallengeListSkin_bindingsSetup();
         if(_loc4_)
         {
            §§goto(addr133);
         }
         §§goto(addr261);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            ChallengeListSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || Boolean(param1))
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
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      private function handleUpdateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.hscrollerBar.scrollpositionChanged();
         }
      }
      
      private function _ChallengeListSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DataGroup = new DataGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.left = 41;
            if(_loc3_ && _loc2_)
            {
            }
            addr67:
            _loc1_.addEventListener("updateComplete",this.__dataGroup_updateComplete);
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.id = "dataGroup";
               if(_loc2_)
               {
                  addr84:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                        addr101:
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                        §§goto(addr122);
                     }
                  }
               }
               §§goto(addr116);
            }
            §§goto(addr106);
         }
         _loc1_.right = 41;
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               _loc1_.focusEnabled = false;
               if(!_loc3_)
               {
                  _loc1_.layout = this._ChallengeListSkin_HorizontalLayout1_c();
                  if(_loc2_)
                  {
                  }
                  addr106:
                  this.dataGroup = _loc1_;
                  if(_loc2_ || Boolean(this))
                  {
                     addr116:
                     BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
                     §§goto(addr122);
                  }
                  addr122:
                  return _loc1_;
               }
               §§goto(addr101);
            }
            §§goto(addr84);
         }
         §§goto(addr67);
      }
      
      private function _ChallengeListSkin_HorizontalLayout1_c() : HorizontalLayout
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HorizontalLayout = new HorizontalLayout();
         if(_loc3_)
         {
            _loc1_.requestedColumnCount = 1;
            if(_loc3_)
            {
               _loc1_.gap = 0;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr45);
            }
         }
         _loc1_.clipAndEnableScrolling = false;
         addr45:
         return _loc1_;
      }
      
      public function __dataGroup_updateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleUpdateComplete(param1);
         }
      }
      
      private function _ChallengeListSkin_CustomHScrollBar1_i() : CustomHScrollBar
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:CustomHScrollBar = new CustomHScrollBar();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.top = -15;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.setStyle("skinClass",ItemviewHbarSkin);
                     if(!_loc2_)
                     {
                        _loc1_.addEventListener("changeEnd",this.__hscrollerBar_changeEnd);
                        if(_loc3_ || _loc2_)
                        {
                           _loc1_.id = "hscrollerBar";
                           if(_loc3_)
                           {
                           }
                        }
                        §§goto(addr113);
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr113);
               }
            }
            §§goto(addr107);
         }
         this.hscrollerBar = _loc1_;
         if(!_loc2_)
         {
            addr107:
            BindingManager.executeBindings(this,"hscrollerBar",this.hscrollerBar);
            §§goto(addr113);
         }
         addr113:
         return _loc1_;
      }
      
      public function __hscrollerBar_changeEnd(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.dataGroup.invalidateProperties();
         }
      }
      
      private function _ChallengeListSkin_bindingsSetup() : Array
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Array = [];
         if(_loc3_)
         {
            _loc1_[0] = new Binding(this,null,null,"hscrollerBar.viewport","dataGroup");
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get dataGroup() : DataGroup
      {
         return this._385593099dataGroup;
      }
      
      public function set dataGroup(param1:DataGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._385593099dataGroup;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._385593099dataGroup = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get hscrollerBar() : CustomHScrollBar
      {
         return this._1684366319hscrollerBar;
      }
      
      public function set hscrollerBar(param1:CustomHScrollBar) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1684366319hscrollerBar;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1684366319hscrollerBar = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hscrollerBar",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : List
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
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
            if(_loc3_ || _loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
         addr67:
      }
   }
}

