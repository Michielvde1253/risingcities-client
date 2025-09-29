package net.bigpoint.cityrama.view.quest.ui.skin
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
   import mx.states.SetProperty;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.CustomVScrollBar;
   import spark.components.DataGroup;
   import spark.components.List;
   import spark.layouts.VerticalLayout;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class QuestSideListSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _385593099dataGroup:DataGroup;
      
      private var _1131217616vScroller:CustomVScrollBar;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:List;
      
      public function QuestSideListSkin()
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
            if(_loc3_ || _loc3_)
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc3_ || _loc3_)
               {
                  §§push(§§newactivation());
                  if(!(_loc4_ && _loc2_))
                  {
                     §§push(null);
                     if(!(_loc4_ && _loc2_))
                     {
                        §§pop().§§slot[3] = §§pop();
                        addr95:
                        if(_loc3_ || _loc1_)
                        {
                           §§push(§§newactivation());
                           if(!_loc4_)
                           {
                              §§push(null);
                           }
                        }
                        super();
                        if(!(_loc4_ && Boolean(this)))
                        {
                           mx_internal::_document = this;
                           if(_loc3_ || Boolean(this))
                           {
                           }
                           addr269:
                           this.currentState = "normal";
                           if(_loc3_)
                           {
                              addr274:
                              states = [new State({
                                 "name":"normal",
                                 "overrides":[]
                              }),new State({
                                 "name":"disabled",
                                 "overrides":[new SetProperty().initializeFromObject({
                                    "name":"alpha",
                                    "value":0.5
                                 })]
                              })];
                              if(!_loc4_)
                              {
                                 addr302:
                                 i = 0;
                                 addr301:
                              }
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
                                       if(_loc4_ && _loc3_)
                                       {
                                          break;
                                       }
                                       §§push(§§newactivation());
                                       if(!(_loc4_ && Boolean(this)))
                                       {
                                          §§push(§§pop().§§slot[4]);
                                          if(!(_loc4_ && _loc3_))
                                          {
                                             §§push(uint(§§pop() + 1));
                                             if(_loc4_)
                                             {
                                                continue loop2;
                                             }
                                          }
                                          §§push(§§newactivation());
                                          if(!_loc4_)
                                          {
                                             §§pop().§§slot[4] = §§pop();
                                             if(_loc4_ && _loc2_)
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
                        §§push(§§newactivation());
                        if(_loc4_)
                        {
                        }
                        §§pop().§§slot[3] = this;
                        if(_loc4_ && _loc2_)
                        {
                        }
                        §§goto(addr301);
                     }
                  }
               }
               if(_watcherSetupUtil == null)
               {
                  if(_loc3_ || _loc2_)
                  {
                     addr168:
                     §§push(§§newactivation());
                     if(_loc3_)
                     {
                        §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_quest_ui_skin_QuestSideListSkinWatcherSetupUtil");
                        addr171:
                        if(!_loc4_)
                        {
                           §§push(§§newactivation());
                           if(!_loc4_)
                           {
                              addr188:
                              §§pop().§§slot[5]["init"](null);
                              if(_loc4_)
                              {
                              }
                           }
                        }
                        addr211:
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(!_loc4_)
                        {
                           mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                           if(_loc4_)
                           {
                           }
                        }
                        §§goto(addr269);
                     }
                     §§goto(addr302);
                  }
                  addr245:
                  this.blendMode = "normal";
                  if(!(_loc4_ && _loc3_))
                  {
                     this.mxmlContent = [this._QuestSideListSkin_DataGroup1_i(),this._QuestSideListSkin_CustomVScrollBar1_i()];
                     if(_loc3_ || _loc2_)
                     {
                        §§goto(addr269);
                     }
                     §§goto(addr302);
                  }
                  §§goto(addr269);
               }
               _watcherSetupUtil.setup(this,function(param1:String):*
               {
                  return target[param1];
               },function(param1:String):*
               {
                  return QuestSideListSkin[param1];
               },bindings,watchers);
               if(_loc3_)
               {
                  §§goto(addr211);
               }
               §§goto(addr245);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(!(_loc4_ && _loc3_))
               {
                  this.mx_internal::_watchers = [];
                  if(!_loc4_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!_loc4_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc3_)
                        {
                           §§goto(addr95);
                        }
                        §§goto(addr168);
                     }
                  }
                  addr132:
                  §§push(§§newactivation());
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§pop().§§slot[2] = [];
                     if(_loc3_)
                     {
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                           §§goto(addr95);
                        }
                        §§goto(addr188);
                     }
                  }
               }
               §§goto(addr171);
            }
            §§goto(addr274);
         }
         §§pop().§§slot[1] = this._QuestSideListSkin_bindingsSetup();
         if(!(_loc4_ && Boolean(this)))
         {
            §§goto(addr132);
         }
         §§goto(addr171);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            QuestSideListSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr49);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_ || Boolean(this))
            {
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
         }
         addr49:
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
         if(!_loc3_)
         {
            this.vScroller.scrollpositionChanged();
         }
      }
      
      private function _QuestSideListSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DataGroup = new DataGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.top = 20;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.bottom = 15;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               addr61:
               _loc1_.layout = this._QuestSideListSkin_VerticalLayout1_c();
               if(_loc2_)
               {
                  _loc1_.addEventListener("updateComplete",this.__dataGroup_updateComplete);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.id = "dataGroup";
                     if(_loc3_)
                     {
                     }
                  }
                  addr101:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr116);
               }
               §§goto(addr106);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr101);
            }
            addr106:
            this.dataGroup = _loc1_;
            if(_loc2_ || _loc3_)
            {
               §§goto(addr116);
            }
            addr116:
            BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
            return _loc1_;
         }
         _loc1_.percentWidth = 100;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr61);
         }
         §§goto(addr101);
      }
      
      private function _QuestSideListSkin_VerticalLayout1_c() : VerticalLayout
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VerticalLayout = new VerticalLayout();
         if(!_loc3_)
         {
            _loc1_.useVirtualLayout = true;
            if(_loc2_)
            {
               _loc1_.horizontalAlign = "left";
               if(_loc2_)
               {
                  _loc1_.clipAndEnableScrolling = false;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.requestedMinRowCount = 1;
                     if(_loc2_)
                     {
                     }
                  }
                  addr73:
                  _loc1_.gap = 0;
               }
               addr68:
               _loc1_.rowHeight = 60;
               if(_loc2_)
               {
                  §§goto(addr73);
               }
            }
            _loc1_.requestedMaxRowCount = 4;
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr68);
            }
         }
         return _loc1_;
      }
      
      public function __dataGroup_updateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.handleUpdateComplete(param1);
         }
      }
      
      private function _QuestSideListSkin_CustomVScrollBar1_i() : CustomVScrollBar
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:CustomVScrollBar = new CustomVScrollBar();
         if(!_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
               }
               §§goto(addr80);
            }
         }
         _loc1_.id = "vScroller";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc3_)
               {
               }
            }
            §§goto(addr69);
         }
         _loc1_.document = this;
         if(_loc3_ || _loc2_)
         {
            addr69:
            this.vScroller = _loc1_;
            if(!_loc2_)
            {
               addr74:
               BindingManager.executeBindings(this,"vScroller",this.vScroller);
            }
            addr80:
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _QuestSideListSkin_bindingsSetup() : Array
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Array = [];
         if(!(_loc2_ && _loc3_))
         {
            _loc1_[0] = new Binding(this,null,null,"vScroller.viewport","dataGroup");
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._385593099dataGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr44:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
                  }
               }
            }
            §§goto(addr63);
         }
         this._385593099dataGroup = param1;
         if(_loc4_)
         {
            §§goto(addr44);
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get vScroller() : CustomVScrollBar
      {
         return this._1131217616vScroller;
      }
      
      public function set vScroller(param1:CustomVScrollBar) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1131217616vScroller;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1131217616vScroller = param1;
                  if(_loc4_ || Boolean(this))
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"vScroller",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : List
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
                  }
               }
            }
            §§goto(addr73);
         }
         this._213507019hostComponent = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            §§goto(addr54);
         }
         addr73:
      }
   }
}

