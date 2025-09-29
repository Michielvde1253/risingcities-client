package net.bigpoint.cityrama.view.storageBook.ui.components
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
   import spark.components.Group;
   import spark.components.Image;
   import spark.components.supportClasses.ItemRenderer;
   import spark.effects.Animate;
   import spark.effects.animation.MotionPath;
   import spark.effects.animation.SimpleMotionPath;
   
   use namespace mx_internal;
   
   public class StorageCategoryItemRenderer extends ItemRenderer implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _2008488570ImageContainer:Group;
      
      public var _StorageCategoryItemRenderer_Animate1:Animate;
      
      public var _StorageCategoryItemRenderer_Animate2:Animate;
      
      public var _StorageCategoryItemRenderer_Animate3:Animate;
      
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
      
      public function StorageCategoryItemRenderer()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc4_ && _loc1_))
         {
            §§push(null);
            if(_loc3_ || _loc2_)
            {
               §§pop().§§slot[3] = §§pop();
               addr55:
               if(!(_loc4_ && _loc1_))
               {
                  §§push(§§newactivation());
                  if(!_loc4_)
                  {
                     §§push(null);
                  }
               }
               this.mx_internal::_bindings = [];
               if(!_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_ || _loc1_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_)
                     {
                     }
                     addr153:
                     if(_watcherSetupUtil == null)
                     {
                        if(!_loc4_)
                        {
                           §§push(§§newactivation());
                           if(_loc3_ || _loc3_)
                           {
                           }
                           addr181:
                           §§pop().§§slot[5]["init"](null);
                           if(_loc4_ && Boolean(this))
                           {
                           }
                           mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                           addr209:
                           if(!(_loc4_ && _loc1_))
                           {
                              mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                              if(!_loc4_)
                              {
                                 addr255:
                                 this.autoDrawBackground = false;
                                 if(_loc3_)
                                 {
                                 }
                              }
                              this.left = 10;
                              if(!_loc4_)
                              {
                                 this.postLayoutTransformOffsets = this._StorageCategoryItemRenderer_TransformOffsets1_i();
                                 if(_loc3_)
                                 {
                                    this.transitions = [this._StorageCategoryItemRenderer_Transition1_c(),this._StorageCategoryItemRenderer_Transition2_c(),this._StorageCategoryItemRenderer_Transition3_c()];
                                    if(_loc4_ && _loc3_)
                                    {
                                    }
                                    addr393:
                                    i = 0;
                                    addr396:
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
                                                   if(!_loc3_)
                                                   {
                                                      break;
                                                   }
                                                   §§push(§§newactivation());
                                                   if(!(_loc3_ || Boolean(this)))
                                                   {
                                                      continue loop1;
                                                   }
                                                   §§push(§§pop().§§slot[4]);
                                                   if(!(_loc4_ && _loc2_))
                                                   {
                                                      §§push(uint(§§pop() + 1));
                                                      if(_loc4_)
                                                      {
                                                         continue loop2;
                                                      }
                                                   }
                                                   §§push(§§newactivation());
                                                   if(_loc4_ && _loc3_)
                                                   {
                                                      continue;
                                                   }
                                                   §§pop().§§slot[4] = §§pop();
                                                   if(!(_loc4_ && _loc1_))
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
                                    addr392:
                                 }
                                 addr299:
                                 this.addEventListener("creationComplete",this.___StorageCategoryItemRenderer_ItemRenderer1_creationComplete);
                                 if(_loc3_ || _loc1_)
                                 {
                                 }
                                 §§goto(addr396);
                              }
                              addr287:
                              this.mxmlContent = [this._StorageCategoryItemRenderer_Group1_i()];
                              if(_loc4_)
                              {
                              }
                              §§goto(addr396);
                           }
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
                           if(_loc3_ || Boolean(this))
                           {
                              §§goto(addr392);
                           }
                           §§goto(addr396);
                        }
                        addr173:
                        §§push(§§newactivation());
                        if(!(_loc4_ && _loc1_))
                        {
                           §§goto(addr181);
                        }
                        §§goto(addr393);
                     }
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return StorageCategoryItemRenderer[param1];
                     },bindings,watchers);
                     if(_loc3_)
                     {
                        §§goto(addr209);
                     }
                  }
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(_loc3_)
                  {
                     super();
                     if(_loc3_ || _loc2_)
                     {
                        mx_internal::_document = this;
                        if(_loc3_ || Boolean(this))
                        {
                        }
                        §§goto(addr181);
                     }
                     §§push(§§newactivation());
                     if(!(_loc4_ && _loc3_))
                     {
                        §§pop().§§slot[1] = this._StorageCategoryItemRenderer_bindingsSetup();
                        if(_loc3_ || _loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc3_)
                           {
                              §§pop().§§slot[2] = [];
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§push(§§newactivation());
                                 if(_loc4_ && _loc2_)
                                 {
                                 }
                              }
                              §§goto(addr393);
                           }
                           §§goto(addr181);
                        }
                        §§goto(addr255);
                     }
                     §§pop().§§slot[3] = this;
                     if(_loc3_ || _loc2_)
                     {
                        §§goto(addr153);
                     }
                     §§goto(addr393);
                  }
                  §§goto(addr287);
               }
               this.currentState = "normal";
               if(!_loc4_)
               {
                  §§goto(addr299);
               }
               §§goto(addr393);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc4_ && _loc2_)
            {
            }
            §§goto(addr55);
         }
         §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_storageBook_ui_components_StorageCategoryItemRendererWatcherSetupUtil");
         if(_loc3_)
         {
            §§goto(addr173);
         }
         §§goto(addr393);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && StorageCategoryItemRenderer))
         {
            StorageCategoryItemRenderer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc2_ && Boolean(param1)))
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
      
      private function init() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            setStyle("rollOverColor",7295819);
            if(_loc1_ && _loc2_)
            {
            }
            §§goto(addr43);
         }
         setStyle("selectionColor",13670794);
         addr43:
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:SideMenueArchCategoryVO = null;
         if(!(_loc3_ && _loc3_))
         {
            super.data = param1;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr36);
         }
         if(param1)
         {
            §§goto(addr36);
         }
         addr36:
         _loc2_ = param1 as SideMenueArchCategoryVO;
         if(!(_loc3_ && Boolean(param1)))
         {
            this.visual.source = _loc2_.visual;
            if(_loc4_)
            {
               this.visualActive.source = _loc2_.visualActive;
               if(_loc3_)
               {
               }
               addr107:
               this.enabled = _loc2_.enable;
            }
            this.visualIcon.source = _loc2_.visualIcon;
            if(_loc4_ || Boolean(param1))
            {
               this.selectionRing.source = _loc2_.selectionRing;
               if(_loc3_)
               {
               }
            }
            this.ImageContainer.toolTip = _loc2_.tooltip;
            if(_loc4_ || _loc3_)
            {
               §§goto(addr107);
            }
         }
      }
      
      private function _StorageCategoryItemRenderer_TransformOffsets1_i() : TransformOffsets
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TransformOffsets = new TransformOffsets();
         if(_loc3_ || Boolean(_loc1_))
         {
            this.offsets = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr43);
         }
         BindingManager.executeBindings(this,"offsets",this.offsets);
         addr43:
         return _loc1_;
      }
      
      private function _StorageCategoryItemRenderer_Transition1_c() : Transition
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Transition = new Transition();
         if(_loc3_)
         {
            _loc1_.fromState = "*";
            if(_loc3_)
            {
               _loc1_.toState = "hovered";
               if(!_loc2_)
               {
                  _loc1_.autoReverse = false;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr46);
         }
         _loc1_.effect = this._StorageCategoryItemRenderer_Animate1_i();
         addr46:
         return _loc1_;
      }
      
      private function _StorageCategoryItemRenderer_Animate1_i() : Animate
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Animate = new Animate();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.duration = 200;
            if(_loc3_)
            {
               _loc1_.motionPaths = new <MotionPath>[this._StorageCategoryItemRenderer_SimpleMotionPath1_c()];
               if(_loc3_ || Boolean(this))
               {
                  this._StorageCategoryItemRenderer_Animate1 = _loc1_;
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               §§goto(addr80);
            }
         }
         BindingManager.executeBindings(this,"_StorageCategoryItemRenderer_Animate1",this._StorageCategoryItemRenderer_Animate1);
         addr80:
         return _loc1_;
      }
      
      private function _StorageCategoryItemRenderer_SimpleMotionPath1_c() : SimpleMotionPath
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SimpleMotionPath = new SimpleMotionPath();
         if(!_loc3_)
         {
            _loc1_.property = "x";
         }
         return _loc1_;
      }
      
      private function _StorageCategoryItemRenderer_Transition2_c() : Transition
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Transition = new Transition();
         if(!_loc3_)
         {
            _loc1_.fromState = "selected";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.toState = "normal";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.autoReverse = false;
                  if(_loc3_)
                  {
                  }
               }
            }
            _loc1_.effect = this._StorageCategoryItemRenderer_Animate2_i();
         }
         return _loc1_;
      }
      
      private function _StorageCategoryItemRenderer_Animate2_i() : Animate
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Animate = new Animate();
         if(_loc2_)
         {
            _loc1_.duration = 200;
            if(_loc2_)
            {
            }
            §§goto(addr58);
         }
         _loc1_.motionPaths = new <MotionPath>[this._StorageCategoryItemRenderer_SimpleMotionPath2_c()];
         if(_loc2_ || Boolean(_loc1_))
         {
            addr58:
            this._StorageCategoryItemRenderer_Animate2 = _loc1_;
            if(!(_loc3_ && Boolean(this)))
            {
               addr68:
               BindingManager.executeBindings(this,"_StorageCategoryItemRenderer_Animate2",this._StorageCategoryItemRenderer_Animate2);
            }
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _StorageCategoryItemRenderer_SimpleMotionPath2_c() : SimpleMotionPath
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SimpleMotionPath = new SimpleMotionPath();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.property = "x";
         }
         return _loc1_;
      }
      
      private function _StorageCategoryItemRenderer_Transition3_c() : Transition
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Transition = new Transition();
         if(_loc3_)
         {
            _loc1_.fromState = "hovered";
            if(!_loc2_)
            {
               _loc1_.toState = "normal";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.autoReverse = false;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr51);
         }
         _loc1_.effect = this._StorageCategoryItemRenderer_Animate3_i();
         addr51:
         return _loc1_;
      }
      
      private function _StorageCategoryItemRenderer_Animate3_i() : Animate
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Animate = new Animate();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.duration = 200;
            if(!_loc2_)
            {
               _loc1_.motionPaths = new <MotionPath>[this._StorageCategoryItemRenderer_SimpleMotionPath3_c()];
               if(_loc2_ && _loc3_)
               {
               }
            }
            §§goto(addr80);
         }
         this._StorageCategoryItemRenderer_Animate3 = _loc1_;
         if(_loc3_ || _loc3_)
         {
            BindingManager.executeBindings(this,"_StorageCategoryItemRenderer_Animate3",this._StorageCategoryItemRenderer_Animate3);
         }
         addr80:
         return _loc1_;
      }
      
      private function _StorageCategoryItemRenderer_SimpleMotionPath3_c() : SimpleMotionPath
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SimpleMotionPath = new SimpleMotionPath();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.property = "x";
         }
         return _loc1_;
      }
      
      private function _StorageCategoryItemRenderer_Group1_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.mxmlContent = [this._StorageCategoryItemRenderer_Image1_i(),this._StorageCategoryItemRenderer_Image2_i(),this._StorageCategoryItemRenderer_Image3_i(),this._StorageCategoryItemRenderer_Image4_i()];
            if(_loc3_ || _loc3_)
            {
               _loc1_.id = "ImageContainer";
               if(_loc3_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                  }
               }
               this.ImageContainer = _loc1_;
               if(_loc2_)
               {
               }
            }
            §§goto(addr93);
         }
         BindingManager.executeBindings(this,"ImageContainer",this.ImageContainer);
         addr93:
         return _loc1_;
      }
      
      private function _StorageCategoryItemRenderer_Image1_i() : Image
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Image = new Image();
         if(!_loc2_)
         {
            _loc1_.source = "";
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc2_)
                  {
                  }
                  addr47:
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        addr59:
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr80);
            }
            this.visual = _loc1_;
            if(!(_loc2_ && Boolean(this)))
            {
               BindingManager.executeBindings(this,"visual",this.visual);
            }
            addr80:
            return _loc1_;
         }
         _loc1_.id = "visual";
         if(_loc3_)
         {
            §§goto(addr47);
         }
         §§goto(addr59);
      }
      
      private function _StorageCategoryItemRenderer_Image2_i() : Image
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Image = new Image();
         if(!_loc3_)
         {
            _loc1_.visible = false;
            if(_loc2_ || _loc2_)
            {
               _loc1_.source = "";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_)
                  {
                  }
                  addr71:
                  _loc1_.document = this;
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               addr88:
               this.visualActive = _loc1_;
               if(!(_loc3_ && _loc3_))
               {
                  addr98:
                  BindingManager.executeBindings(this,"visualActive",this.visualActive);
               }
            }
            return _loc1_;
         }
         _loc1_.verticalCenter = 0;
         if(_loc2_ || _loc3_)
         {
            _loc1_.id = "visualActive";
            if(_loc3_)
            {
            }
            §§goto(addr71);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr71);
            }
            §§goto(addr98);
         }
         §§goto(addr88);
      }
      
      private function _StorageCategoryItemRenderer_Image3_i() : Image
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Image = new Image();
         if(_loc3_ || _loc2_)
         {
            _loc1_.source = "";
            if(_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr57);
            }
            _loc1_.verticalCenter = 0;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr57);
         }
         this.visualIcon = _loc1_;
         if(!(_loc2_ && _loc2_))
         {
            BindingManager.executeBindings(this,"visualIcon",this.visualIcon);
         }
         addr57:
         _loc1_.id = "visualIcon";
         if(_loc3_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _StorageCategoryItemRenderer_Image4_i() : Image
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Image = new Image();
         if(!_loc3_)
         {
            _loc1_.visible = false;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.source = "";
               if(_loc3_ && Boolean(this))
               {
               }
               addr83:
               _loc1_.document = this;
               if(!_loc3_)
               {
                  addr88:
                  this.selectionRing = _loc1_;
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               BindingManager.executeBindings(this,"selectionRing",this.selectionRing);
            }
            return _loc1_;
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.verticalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.id = "selectionRing";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr83);
         }
         §§goto(addr88);
      }
      
      public function ___StorageCategoryItemRenderer_ItemRenderer1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this.init();
         }
      }
      
      private function _StorageCategoryItemRenderer_bindingsSetup() : Array
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Array = [];
         if(_loc3_)
         {
            _loc1_[0] = new Binding(this,null,null,"_StorageCategoryItemRenderer_Animate1.target","offsets");
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr62);
         }
         _loc1_[1] = new Binding(this,null,null,"_StorageCategoryItemRenderer_Animate2.target","offsets");
         if(!_loc2_)
         {
            §§goto(addr62);
         }
         addr62:
         _loc1_[2] = new Binding(this,null,null,"_StorageCategoryItemRenderer_Animate3.target","offsets");
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get ImageContainer() : Group
      {
         return this._2008488570ImageContainer;
      }
      
      public function set ImageContainer(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2008488570ImageContainer;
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
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"ImageContainer",_loc2_,param1));
                  }
               }
            }
            §§goto(addr72);
         }
         this._2008488570ImageContainer = param1;
         if(!(_loc4_ && Boolean(this)))
         {
            §§goto(addr53);
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get offsets() : TransformOffsets
      {
         return this._1548407232offsets;
      }
      
      public function set offsets(param1:TransformOffsets) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1548407232offsets;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._1548407232offsets = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr78);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"offsets",_loc2_,param1));
            }
         }
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get selectionRing() : Image
      {
         return this._1039378908selectionRing;
      }
      
      public function set selectionRing(param1:Image) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1039378908selectionRing;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     addr59:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"selectionRing",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1039378908selectionRing = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            §§goto(addr53);
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get visual() : Image
      {
         return this._816216256visual;
      }
      
      public function set visual(param1:Image) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._816216256visual;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._816216256visual = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"visual",_loc2_,param1));
         addr67:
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
                  this._1073447526visualActive = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"visualActive",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get visualIcon() : Image
      {
         return this._320432167visualIcon;
      }
      
      public function set visualIcon(param1:Image) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._320432167visualIcon;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._320432167visualIcon = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"visualIcon",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
   }
}

