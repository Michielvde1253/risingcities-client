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
   import net.bigpoint.util.LocaUtils;
   import spark.components.DataGroup;
   import spark.components.List;
   import spark.layouts.HorizontalLayout;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class EventSelectionListSkin extends SparkSkin implements IBindingClient, IStateClient2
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
      
      public function EventSelectionListSkin()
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
            if(_loc3_ || _loc3_)
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                  }
                  addr314:
                  §§pop().§§slot[4] = 0;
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
                           while(true)
                           {
                              if(§§pop() < §§pop().§§slot[1].length)
                              {
                                 Binding(bindings[i]).execute();
                                 if(_loc4_ && _loc2_)
                                 {
                                    break;
                                 }
                                 §§push(§§newactivation());
                                 if(_loc4_)
                                 {
                                    continue loop1;
                                 }
                                 §§push(§§pop().§§slot[4]);
                                 if(_loc3_ || Boolean(this))
                                 {
                                    §§push(uint(§§pop() + 1));
                                    if(!_loc3_)
                                    {
                                       continue loop2;
                                    }
                                 }
                                 §§push(§§newactivation());
                                 if(_loc4_)
                                 {
                                    continue;
                                 }
                                 §§pop().§§slot[4] = §§pop();
                                 if(!_loc4_)
                                 {
                                    break;
                                 }
                              }
                              return;
                           }
                           continue loop0;
                        }
                     }
                  }
               }
               addr173:
               if(_watcherSetupUtil == null)
               {
                  if(_loc3_ || _loc2_)
                  {
                     addr190:
                     §§push(§§newactivation());
                     if(!(_loc4_ && _loc1_))
                     {
                        §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_citysquare_ui_components_skins_EventSelectionListSkinWatcherSetupUtil");
                        if(_loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc4_ && _loc2_)
                           {
                           }
                           §§goto(addr314);
                        }
                     }
                     §§pop().§§slot[5]["init"](null);
                     if(_loc3_ || _loc3_)
                     {
                     }
                     §§goto(addr314);
                  }
                  addr241:
                  mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                  if(_loc3_)
                  {
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(!(_loc4_ && _loc1_))
                     {
                        addr280:
                        this.mxmlContent = [this._EventSelectionListSkin_DataGroup1_i(),this._EventSelectionListSkin_CustomHScrollBar1_i()];
                        if(_loc3_)
                        {
                           addr289:
                           this.currentState = "normal";
                           if(_loc3_)
                           {
                           }
                        }
                        addr313:
                        §§goto(addr314);
                        §§push(§§newactivation());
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
                  }
                  §§goto(addr314);
               }
               _watcherSetupUtil.setup(this,function(param1:String):*
               {
                  return target[param1];
               },function(param1:String):*
               {
                  return EventSelectionListSkin[param1];
               },bindings,watchers);
               if(!_loc4_)
               {
                  §§goto(addr241);
               }
               §§goto(addr313);
            }
            addr48:
            §§pop().§§slot[3] = §§pop();
            if(!_loc4_)
            {
               §§push(§§newactivation());
               if(_loc3_ || _loc1_)
               {
                  addr61:
                  §§pop().§§slot[5] = null;
                  if(!(_loc4_ && _loc2_))
                  {
                     this.mx_internal::_bindings = [];
                     if(_loc3_ || _loc1_)
                     {
                        this.mx_internal::_watchers = [];
                        if(!(_loc4_ && Boolean(this)))
                        {
                           this.mx_internal::_bindingsByDestination = {};
                           if(!_loc4_)
                           {
                              this.mx_internal::_bindingsBeginWithWord = {};
                              if(_loc4_ && _loc2_)
                              {
                              }
                              addr128:
                              §§push(§§newactivation());
                              if(_loc3_ || _loc2_)
                              {
                                 §§pop().§§slot[1] = this._EventSelectionListSkin_bindingsSetup();
                                 if(_loc3_ || _loc2_)
                                 {
                                    §§push(§§newactivation());
                                    if(_loc3_)
                                    {
                                       §§pop().§§slot[2] = [];
                                       if(_loc3_ || _loc3_)
                                       {
                                          §§push(§§newactivation());
                                          if(_loc4_ && _loc2_)
                                          {
                                          }
                                       }
                                       §§goto(addr289);
                                    }
                                    §§pop().§§slot[3] = this;
                                    if(_loc4_)
                                    {
                                    }
                                    §§goto(addr173);
                                 }
                                 §§goto(addr190);
                              }
                           }
                        }
                        §§goto(addr280);
                     }
                     addr114:
                     mx_internal::_document = this;
                     if(!(_loc4_ && _loc3_))
                     {
                        §§goto(addr128);
                     }
                     §§goto(addr314);
                  }
                  §§goto(addr241);
               }
               §§goto(addr314);
            }
            super();
            if(_loc3_ || _loc3_)
            {
               §§goto(addr114);
            }
            §§goto(addr128);
         }
         §§push(null);
         if(_loc3_ || _loc2_)
         {
            §§goto(addr48);
         }
         §§goto(addr61);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || EventSelectionListSkin)
         {
            EventSelectionListSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr41);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc2_)
            {
               return;
            }
         }
         else
         {
            §§goto(addr41);
         }
         addr41:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      private function handleUpdateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this.hscrollerBar);
            if(!_loc3_)
            {
               §§pop().scrollpositionChanged();
               if(!(_loc3_ && _loc3_))
               {
                  §§push(this.hscrollerBar);
                  if(!(_loc3_ && _loc3_))
                  {
                     if(!§§pop().decrementButton.toolTip)
                     {
                        if(!_loc3_)
                        {
                           §§push(this.hscrollerBar);
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§pop().decrementButton.toolTip = LocaUtils.getString(String("rcl.tooltips.architecturalBook"),String("rcl.tooltips.architecturalBook.leftArrow"));
                              if(_loc3_)
                              {
                              }
                           }
                        }
                     }
                  }
                  addr80:
                  if(!§§pop().incrementButton.toolTip)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                        §§push(this.hscrollerBar);
                     }
                  }
               }
               §§push(this.hscrollerBar);
               if(!_loc3_)
               {
                  §§goto(addr80);
               }
            }
            §§pop().incrementButton.toolTip = LocaUtils.getString(String("rcl.tooltips.architecturalBook"),String("rcl.tooltips.architecturalBook.rightArrow"));
         }
      }
      
      private function _EventSelectionListSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DataGroup = new DataGroup();
         if(_loc2_)
         {
            _loc1_.left = 41;
            if(_loc2_)
            {
               _loc1_.right = 41;
               if(_loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_)
                  {
                  }
               }
               _loc1_.focusEnabled = false;
               if(!_loc3_)
               {
                  _loc1_.layout = this._EventSelectionListSkin_HorizontalLayout1_c();
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr102);
            }
            _loc1_.addEventListener("updateComplete",this.__dataGroup_updateComplete);
            if(_loc3_)
            {
            }
            §§goto(addr102);
         }
         _loc1_.id = "dataGroup";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr102);
            }
         }
         this.dataGroup = _loc1_;
         if(!_loc3_)
         {
            BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
         }
         addr102:
         return _loc1_;
      }
      
      private function _EventSelectionListSkin_HorizontalLayout1_c() : HorizontalLayout
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HorizontalLayout = new HorizontalLayout();
         if(!_loc3_)
         {
            _loc1_.useVirtualLayout = true;
            if(_loc2_)
            {
            }
            addr63:
            _loc1_.gap = 4;
            if(!(_loc3_ && _loc3_))
            {
               addr73:
               _loc1_.clipAndEnableScrolling = true;
            }
            §§goto(addr76);
         }
         _loc1_.requestedColumnCount = 3;
         if(!_loc3_)
         {
            _loc1_.requestedMaxColumnCount = 3;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.columnWidth = 205;
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr73);
            }
            addr76:
            return _loc1_;
         }
         §§goto(addr63);
      }
      
      public function __dataGroup_updateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleUpdateComplete(param1);
         }
      }
      
      private function _EventSelectionListSkin_CustomHScrollBar1_i() : CustomHScrollBar
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:CustomHScrollBar = new CustomHScrollBar();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.setStyle("skinClass",ItemviewHbarSkin);
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               addr90:
               this.hscrollerBar = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr101);
            }
            BindingManager.executeBindings(this,"hscrollerBar",this.hscrollerBar);
            §§goto(addr101);
         }
         _loc1_.id = "hscrollerBar";
         if(_loc3_ || _loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
               addr101:
               return _loc1_;
            }
            §§goto(addr90);
         }
         _loc1_.document = this;
         if(_loc3_ || _loc3_)
         {
         }
         §§goto(addr90);
      }
      
      private function _EventSelectionListSkin_bindingsSetup() : Array
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Array = [];
         if(_loc3_ || _loc2_)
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._385593099dataGroup = param1;
                  if(_loc3_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr54);
            }
         }
         addr62:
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
                  if(!_loc4_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hscrollerBar",_loc2_,param1));
         addr50:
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
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr72:
      }
   }
}

