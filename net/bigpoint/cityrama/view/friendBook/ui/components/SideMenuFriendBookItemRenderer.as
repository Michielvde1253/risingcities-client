package net.bigpoint.cityrama.view.friendBook.ui.components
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
   import mx.geom.TransformOffsets;
   import mx.states.SetProperty;
   import mx.states.State;
   import mx.states.Transition;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.architecturalBook.vo.SideMenueArchCategoryVO;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import spark.components.Group;
   import spark.components.Image;
   import spark.components.supportClasses.ItemRenderer;
   import spark.effects.Animate;
   import spark.effects.animation.MotionPath;
   import spark.effects.animation.SimpleMotionPath;
   
   use namespace mx_internal;
   
   public class SideMenuFriendBookItemRenderer extends ItemRenderer implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _2008488570ImageContainer:Group;
      
      public var _SideMenuFriendBookItemRenderer_Animate1:Animate;
      
      public var _SideMenuFriendBookItemRenderer_Animate2:Animate;
      
      public var _SideMenuFriendBookItemRenderer_Animate3:Animate;
      
      private var _1844889811newItem:BriskImageDynaLib;
      
      private var _1548407232offsets:TransformOffsets;
      
      private var _1039378908selectionRing:Image;
      
      private var _816216256visual:Image;
      
      private var _1073447526visualActive:Image;
      
      private var _320432167visualIcon:Image;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function SideMenuFriendBookItemRenderer()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc4_ && _loc2_))
         {
            §§push(null);
            if(_loc3_ || _loc2_)
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc3_)
               {
                  addr412:
                  §§push(§§newactivation());
                  if(_loc3_ || _loc3_)
                  {
                     §§push(null);
                  }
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
                           while(§§pop() < §§pop().§§slot[1].length)
                           {
                              Binding(bindings[i]).execute();
                              if(!_loc3_)
                              {
                                 break;
                              }
                              §§push(§§newactivation());
                              if(!_loc4_)
                              {
                                 §§push(§§pop().§§slot[4]);
                                 if(_loc3_ || Boolean(this))
                                 {
                                    §§push(uint(§§pop() + 1));
                                    if(_loc4_ && Boolean(this))
                                    {
                                       continue loop2;
                                    }
                                 }
                                 §§push(§§newactivation());
                                 if(!(_loc4_ && Boolean(this)))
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
                              continue loop1;
                           }
                           return;
                        }
                     }
                  }
               }
               addr233:
               mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
               if(_loc3_ || Boolean(this))
               {
                  addr255:
                  this.autoDrawBackground = false;
                  if(_loc3_ || _loc2_)
                  {
                     this.left = 10;
                     if(!(_loc4_ && Boolean(this)))
                     {
                        addr275:
                        this.postLayoutTransformOffsets = this._SideMenuFriendBookItemRenderer_TransformOffsets1_i();
                        if(_loc4_)
                        {
                        }
                     }
                     addr330:
                     states = [new State({
                        "name":"normal",
                        "overrides":[]
                     }),new State({
                        "name":"hovered",
                        "overrides":[new SetProperty().initializeFromObject({
                           "target":"offsets",
                           "name":"x",
                           "value":8
                        })]
                     }),new State({
                        "name":"selected",
                        "overrides":[new SetProperty().initializeFromObject({
                           "target":"offsets",
                           "name":"x",
                           "value":8
                        }),new SetProperty().initializeFromObject({
                           "target":"visual",
                           "name":"visible",
                           "value":false
                        }),new SetProperty().initializeFromObject({
                           "target":"visualActive",
                           "name":"visible",
                           "value":true
                        }),new SetProperty().initializeFromObject({
                           "target":"selectionRing",
                           "name":"visible",
                           "value":true
                        })]
                     })];
                     if(!(_loc4_ && _loc2_))
                     {
                        addr411:
                        §§goto(addr412);
                        §§push(§§newactivation());
                     }
                     §§goto(addr412);
                  }
                  addr297:
                  this.mxmlContent = [this._SideMenuFriendBookItemRenderer_Group1_i(),this._SideMenuFriendBookItemRenderer_BriskImageDynaLib1_i()];
                  if(!_loc4_)
                  {
                     addr306:
                     this.currentState = "normal";
                     if(_loc3_)
                     {
                     }
                     §§goto(addr330);
                  }
                  this.addEventListener("creationComplete",this.___SideMenuFriendBookItemRenderer_ItemRenderer1_creationComplete);
                  if(!(_loc4_ && _loc1_))
                  {
                     addr323:
                     this.addEventListener("click",this.___SideMenuFriendBookItemRenderer_ItemRenderer1_click);
                     if(_loc3_)
                     {
                        §§goto(addr330);
                     }
                     §§goto(addr411);
                  }
                  §§goto(addr412);
               }
               this.transitions = [this._SideMenuFriendBookItemRenderer_Transition1_c(),this._SideMenuFriendBookItemRenderer_Transition2_c(),this._SideMenuFriendBookItemRenderer_Transition3_c()];
               if(_loc3_ || _loc1_)
               {
                  §§goto(addr297);
               }
               §§goto(addr412);
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc4_ && _loc3_))
            {
               this.mx_internal::_bindings = [];
               if(!_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(!_loc4_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!(_loc4_ && Boolean(this)))
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!(_loc4_ && Boolean(this)))
                        {
                           super();
                           if(!(_loc4_ && _loc1_))
                           {
                              mx_internal::_document = this;
                              if(!(_loc4_ && _loc2_))
                              {
                                 §§push(§§newactivation());
                                 if(!_loc4_)
                                 {
                                    §§pop().§§slot[1] = this._SideMenuFriendBookItemRenderer_bindingsSetup();
                                    if(!_loc4_)
                                    {
                                       §§push(§§newactivation());
                                       if(!_loc4_)
                                       {
                                          §§pop().§§slot[2] = [];
                                          if(!(_loc4_ && Boolean(this)))
                                          {
                                             §§push(§§newactivation());
                                             if(_loc4_ && _loc1_)
                                             {
                                             }
                                          }
                                          §§goto(addr255);
                                       }
                                    }
                                    §§goto(addr233);
                                 }
                                 addr161:
                                 §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_friendBook_ui_components_SideMenuFriendBookItemRendererWatcherSetupUtil");
                                 if(_loc4_)
                                 {
                                 }
                                 §§goto(addr412);
                              }
                           }
                           §§goto(addr306);
                        }
                        §§goto(addr323);
                     }
                     addr153:
                     §§push(§§newactivation());
                     if(_loc3_ || _loc3_)
                     {
                        §§goto(addr161);
                     }
                     addr176:
                     §§pop().§§slot[5]["init"](null);
                     if(!(_loc4_ && _loc1_))
                     {
                        addr193:
                        _watcherSetupUtil.setup(this,function(param1:String):*
                        {
                           return target[param1];
                        },function(param1:String):*
                        {
                           return SideMenuFriendBookItemRenderer[param1];
                        },bindings,watchers);
                        if(_loc3_ || _loc3_)
                        {
                           mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                           if(_loc4_)
                           {
                           }
                           §§goto(addr255);
                        }
                     }
                     §§goto(addr233);
                  }
               }
               §§push(§§newactivation());
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr176);
               }
               §§goto(addr412);
            }
            §§goto(addr275);
         }
         §§pop().§§slot[3] = this;
         if(_loc3_ || Boolean(this))
         {
            if(_watcherSetupUtil == null)
            {
               if(_loc3_)
               {
                  §§goto(addr153);
               }
               §§goto(addr275);
            }
            §§goto(addr193);
         }
         §§goto(addr330);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            SideMenuFriendBookItemRenderer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || Boolean(this))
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
      
      private function init() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            setStyle("rollOverColor",7295819);
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr31);
         }
         setStyle("selectionColor",13670794);
         addr31:
      }
      
      private function checkResetToIndex(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(this.currentState == "selected")
            {
               if(!(_loc3_ && _loc3_))
               {
                  dispatchEvent(new Event("CloseDetailView_Event",true,true));
               }
            }
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:SideMenueArchCategoryVO = null;
         if(!_loc5_)
         {
            super.data = param1;
            if(!_loc5_)
            {
               if(!param1)
               {
               }
               §§goto(addr104);
            }
         }
         _loc2_ = param1 as SideMenueArchCategoryVO;
         if(!_loc5_)
         {
            this.newItem.visible = this.newItem.includeInLayout = _loc2_.isNew;
            if(_loc4_)
            {
               this.visual.source = _loc2_.visual;
               if(_loc4_)
               {
                  this.visualActive.source = _loc2_.visualActive;
                  if(_loc5_)
                  {
                  }
                  §§goto(addr81);
               }
               this.visualIcon.source = _loc2_.visualIcon;
               if(!_loc5_)
               {
                  addr81:
                  this.selectionRing.source = _loc2_.selectionRing;
                  if(_loc4_)
                  {
                  }
                  §§goto(addr104);
               }
            }
            §§goto(addr100);
         }
         this.ImageContainer.toolTip = _loc2_.tooltip;
         if(!(_loc5_ && Boolean(_loc2_)))
         {
            addr100:
            this.enabled = _loc2_.enable;
            §§goto(addr104);
         }
         addr104:
      }
      
      override protected function stateChanged(param1:String, param2:String, param3:Boolean) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || param3)
         {
            super.stateChanged(param1,param2,param3);
            if(!_loc5_)
            {
               if(param1 == "selected")
               {
                  if(_loc4_ || Boolean(param2))
                  {
                     §§push(this.newItem);
                     if(!(_loc5_ && param3))
                     {
                        if(§§pop().visible)
                        {
                           if(_loc5_ && Boolean(param1))
                           {
                           }
                        }
                     }
                     addr73:
                     §§push(false);
                     if(_loc4_ || Boolean(this))
                     {
                        §§pop().visible = §§pop();
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                     §§pop().includeInLayout = §§pop();
                  }
               }
               return;
            }
            §§push(this.newItem);
            if(!_loc5_)
            {
               §§goto(addr73);
            }
            addr91:
            §§goto(addr73);
            §§push(false);
         }
         §§goto(addr91);
         §§push(this.newItem);
      }
      
      private function _SideMenuFriendBookItemRenderer_TransformOffsets1_i() : TransformOffsets
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TransformOffsets = new TransformOffsets();
         if(_loc3_)
         {
            this.offsets = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr38);
         }
         BindingManager.executeBindings(this,"offsets",this.offsets);
         addr38:
         return _loc1_;
      }
      
      private function _SideMenuFriendBookItemRenderer_Transition1_c() : Transition
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Transition = new Transition();
         if(_loc2_)
         {
            _loc1_.fromState = "*";
            if(_loc2_)
            {
               _loc1_.toState = "hovered";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.autoReverse = false;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.effect = this._SideMenuFriendBookItemRenderer_Animate1_i();
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _SideMenuFriendBookItemRenderer_Animate1_i() : Animate
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Animate = new Animate();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.duration = 200;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.motionPaths = new <MotionPath>[this._SideMenuFriendBookItemRenderer_SimpleMotionPath1_c()];
               if(_loc3_)
               {
                  this._SideMenuFriendBookItemRenderer_Animate1 = _loc1_;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr80);
         }
         BindingManager.executeBindings(this,"_SideMenuFriendBookItemRenderer_Animate1",this._SideMenuFriendBookItemRenderer_Animate1);
         addr80:
         return _loc1_;
      }
      
      private function _SideMenuFriendBookItemRenderer_SimpleMotionPath1_c() : SimpleMotionPath
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SimpleMotionPath = new SimpleMotionPath();
         if(_loc3_)
         {
            _loc1_.property = "x";
         }
         return _loc1_;
      }
      
      private function _SideMenuFriendBookItemRenderer_Transition2_c() : Transition
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Transition = new Transition();
         if(!_loc2_)
         {
            _loc1_.fromState = "selected";
            if(!_loc2_)
            {
               _loc1_.toState = "normal";
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr51);
            }
         }
         _loc1_.autoReverse = false;
         if(_loc3_)
         {
            _loc1_.effect = this._SideMenuFriendBookItemRenderer_Animate2_i();
         }
         addr51:
         return _loc1_;
      }
      
      private function _SideMenuFriendBookItemRenderer_Animate2_i() : Animate
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Animate = new Animate();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.duration = 200;
            if(_loc3_)
            {
            }
            §§goto(addr63);
         }
         _loc1_.motionPaths = new <MotionPath>[this._SideMenuFriendBookItemRenderer_SimpleMotionPath2_c()];
         if(_loc2_)
         {
            this._SideMenuFriendBookItemRenderer_Animate2 = _loc1_;
            if(_loc2_)
            {
               §§goto(addr63);
            }
         }
         addr63:
         BindingManager.executeBindings(this,"_SideMenuFriendBookItemRenderer_Animate2",this._SideMenuFriendBookItemRenderer_Animate2);
         return _loc1_;
      }
      
      private function _SideMenuFriendBookItemRenderer_SimpleMotionPath2_c() : SimpleMotionPath
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SimpleMotionPath = new SimpleMotionPath();
         if(!_loc2_)
         {
            _loc1_.property = "x";
         }
         return _loc1_;
      }
      
      private function _SideMenuFriendBookItemRenderer_Transition3_c() : Transition
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Transition = new Transition();
         if(!_loc3_)
         {
            _loc1_.fromState = "hovered";
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr53);
         }
         _loc1_.toState = "normal";
         if(!(_loc3_ && _loc2_))
         {
            addr53:
            _loc1_.autoReverse = false;
            if(!(_loc3_ && _loc2_))
            {
               addr63:
               _loc1_.effect = this._SideMenuFriendBookItemRenderer_Animate3_i();
            }
            return _loc1_;
         }
         §§goto(addr63);
      }
      
      private function _SideMenuFriendBookItemRenderer_Animate3_i() : Animate
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Animate = new Animate();
         if(_loc3_)
         {
            _loc1_.duration = 200;
            if(!_loc2_)
            {
               _loc1_.motionPaths = new <MotionPath>[this._SideMenuFriendBookItemRenderer_SimpleMotionPath3_c()];
               if(_loc2_)
               {
               }
            }
            this._SideMenuFriendBookItemRenderer_Animate3 = _loc1_;
            if(!_loc2_)
            {
               BindingManager.executeBindings(this,"_SideMenuFriendBookItemRenderer_Animate3",this._SideMenuFriendBookItemRenderer_Animate3);
            }
         }
         return _loc1_;
      }
      
      private function _SideMenuFriendBookItemRenderer_SimpleMotionPath3_c() : SimpleMotionPath
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SimpleMotionPath = new SimpleMotionPath();
         if(!_loc2_)
         {
            _loc1_.property = "x";
         }
         return _loc1_;
      }
      
      private function _SideMenuFriendBookItemRenderer_Group1_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._SideMenuFriendBookItemRenderer_Image1_i(),this._SideMenuFriendBookItemRenderer_Image2_i(),this._SideMenuFriendBookItemRenderer_Image3_i(),this._SideMenuFriendBookItemRenderer_Image4_i()];
            if(_loc2_)
            {
               _loc1_.id = "ImageContainer";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     addr76:
                     BindingManager.executeBindings(this,"ImageContainer",this.ImageContainer);
                  }
               }
               addr66:
               this.ImageContainer = _loc1_;
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr76);
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            §§goto(addr66);
         }
         §§goto(addr76);
      }
      
      private function _SideMenuFriendBookItemRenderer_Image1_i() : Image
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Image = new Image();
         if(_loc3_)
         {
            _loc1_.source = "";
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr85);
            }
            §§goto(addr69);
         }
         _loc1_.id = "visual";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
            }
            addr69:
            this.visual = _loc1_;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               BindingManager.executeBindings(this,"visual",this.visual);
            }
            §§goto(addr85);
         }
         addr85:
         return _loc1_;
      }
      
      private function _SideMenuFriendBookItemRenderer_Image2_i() : Image
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Image = new Image();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.visible = false;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr113);
         }
         _loc1_.source = "";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || _loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.id = "visualActive";
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr113);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.document = this;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr113);
            }
         }
         this.visualActive = _loc1_;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr113);
         }
         addr113:
         BindingManager.executeBindings(this,"visualActive",this.visualActive);
         return _loc1_;
      }
      
      private function _SideMenuFriendBookItemRenderer_Image3_i() : Image
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Image = new Image();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.source = "";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_)
                  {
                  }
               }
               _loc1_.id = "visualIcon";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
                  this.visualIcon = _loc1_;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            §§goto(addr99);
         }
         BindingManager.executeBindings(this,"visualIcon",this.visualIcon);
         addr99:
         return _loc1_;
      }
      
      private function _SideMenuFriendBookItemRenderer_Image4_i() : Image
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Image = new Image();
         if(_loc2_)
         {
            _loc1_.visible = false;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.source = "";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               addr88:
               _loc1_.document = this;
               if(!_loc3_)
               {
                  addr93:
                  this.selectionRing = _loc1_;
                  if(_loc2_ || Boolean(this))
                  {
                     addr103:
                     BindingManager.executeBindings(this,"selectionRing",this.selectionRing);
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.verticalCenter = 0;
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.id = "selectionRing";
            if(_loc2_)
            {
            }
            §§goto(addr103);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr88);
            }
         }
         §§goto(addr93);
      }
      
      private function _SideMenuFriendBookItemRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaBmpSourceName = "symbol_new_small";
            if(!_loc3_)
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.right = 0;
                  if(_loc2_)
                  {
                     _loc1_.top = 0;
                     if(_loc3_)
                     {
                     }
                     addr103:
                     this.newItem = _loc1_;
                     if(_loc2_ || _loc3_)
                     {
                        BindingManager.executeBindings(this,"newItem",this.newItem);
                     }
                  }
                  §§goto(addr119);
               }
               addr86:
               _loc1_.document = this;
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr103);
               }
               §§goto(addr119);
            }
            addr66:
            _loc1_.id = "newItem";
            if(!(_loc3_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr119);
               }
               §§goto(addr103);
            }
            §§goto(addr86);
         }
         _loc1_.includeInLayout = false;
         if(!_loc3_)
         {
            _loc1_.visible = false;
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr66);
            }
         }
         addr119:
         return _loc1_;
      }
      
      public function ___SideMenuFriendBookItemRenderer_ItemRenderer1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.init();
         }
      }
      
      public function ___SideMenuFriendBookItemRenderer_ItemRenderer1_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this.checkResetToIndex(param1);
         }
      }
      
      private function _SideMenuFriendBookItemRenderer_bindingsSetup() : Array
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Array = [];
         if(_loc3_)
         {
            _loc1_[0] = new Binding(this,null,null,"_SideMenuFriendBookItemRenderer_Animate1.target","offsets");
            if(!_loc2_)
            {
               _loc1_[1] = new Binding(this,null,null,"_SideMenuFriendBookItemRenderer_Animate2.target","offsets");
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr72);
            }
         }
         _loc1_[2] = new Binding(this,null,null,"_SideMenuFriendBookItemRenderer_Animate3.target","offsets");
         addr72:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get ImageContainer() : Group
      {
         return this._2008488570ImageContainer;
      }
      
      public function set ImageContainer(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2008488570ImageContainer;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._2008488570ImageContainer = param1;
                  if(!(_loc3_ && _loc3_))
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"ImageContainer",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get newItem() : BriskImageDynaLib
      {
         return this._1844889811newItem;
      }
      
      public function set newItem(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1844889811newItem;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1844889811newItem = param1;
                  if(_loc3_)
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"newItem",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr64);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get offsets() : TransformOffsets
      {
         return this._1548407232offsets;
      }
      
      public function set offsets(param1:TransformOffsets) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1548407232offsets;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1548407232offsets = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"offsets",_loc2_,param1));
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
      public function get selectionRing() : Image
      {
         return this._1039378908selectionRing;
      }
      
      public function set selectionRing(param1:Image) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1039378908selectionRing;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1039378908selectionRing = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"selectionRing",_loc2_,param1));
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
      public function get visual() : Image
      {
         return this._816216256visual;
      }
      
      public function set visual(param1:Image) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._816216256visual;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._816216256visual = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"visual",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get visualActive() : Image
      {
         return this._1073447526visualActive;
      }
      
      public function set visualActive(param1:Image) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1073447526visualActive;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"visualActive",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._1073447526visualActive = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  §§goto(addr55);
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get visualIcon() : Image
      {
         return this._320432167visualIcon;
      }
      
      public function set visualIcon(param1:Image) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._320432167visualIcon;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._320432167visualIcon = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"visualIcon",_loc2_,param1));
            }
         }
         addr62:
      }
   }
}

