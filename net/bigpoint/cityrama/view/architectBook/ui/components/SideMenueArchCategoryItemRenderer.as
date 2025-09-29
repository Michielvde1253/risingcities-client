package net.bigpoint.cityrama.view.architectBook.ui.components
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
   
   public class SideMenueArchCategoryItemRenderer extends ItemRenderer implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _2008488570ImageContainer:Group;
      
      public var _SideMenueArchCategoryItemRenderer_Animate1:Animate;
      
      public var _SideMenueArchCategoryItemRenderer_Animate2:Animate;
      
      public var _SideMenueArchCategoryItemRenderer_Animate3:Animate;
      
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
      
      public function SideMenueArchCategoryItemRenderer()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(_loc3_ || _loc1_)
         {
            §§push(null);
            if(_loc3_)
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                     §§push(null);
                     if(!_loc4_)
                     {
                        §§pop().§§slot[3] = §§pop();
                        addr406:
                        if(_loc3_ || Boolean(this))
                        {
                           §§push(§§newactivation());
                           if(!_loc4_)
                           {
                              §§push(null);
                           }
                        }
                        i = 0;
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
                                    if(_loc3_ || _loc1_)
                                    {
                                       §§push(§§pop().§§slot[4]);
                                       if(!(_loc4_ && Boolean(this)))
                                       {
                                          §§push(uint(§§pop() + 1));
                                          if(_loc3_ || _loc1_)
                                          {
                                             §§push(§§newactivation());
                                             if(!(_loc4_ && _loc1_))
                                             {
                                                §§pop().§§slot[4] = §§pop();
                                                if(!(_loc3_ || Boolean(this)))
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
               addr193:
               _watcherSetupUtil.setup(this,function(param1:String):*
               {
                  return target[param1];
               },function(param1:String):*
               {
                  return SideMenueArchCategoryItemRenderer[param1];
               },bindings,watchers);
               if(_loc3_)
               {
                  addr204:
                  mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(!(_loc4_ && _loc1_))
                     {
                        this.autoDrawBackground = false;
                        if(_loc3_)
                        {
                        }
                        §§goto(addr406);
                     }
                     this.left = 10;
                     if(!_loc4_)
                     {
                        this.postLayoutTransformOffsets = this._SideMenueArchCategoryItemRenderer_TransformOffsets1_i();
                        if(_loc3_ || _loc3_)
                        {
                           addr276:
                           this.transitions = [this._SideMenueArchCategoryItemRenderer_Transition1_c(),this._SideMenueArchCategoryItemRenderer_Transition2_c(),this._SideMenueArchCategoryItemRenderer_Transition3_c()];
                           if(_loc3_)
                           {
                           }
                        }
                        §§goto(addr406);
                     }
                     addr306:
                     this.addEventListener("creationComplete",this.___SideMenueArchCategoryItemRenderer_ItemRenderer1_creationComplete);
                     if(_loc3_)
                     {
                     }
                     §§goto(addr406);
                  }
                  this.mxmlContent = [this._SideMenueArchCategoryItemRenderer_Group1_i(),this._SideMenueArchCategoryItemRenderer_BriskImageDynaLib1_i()];
                  if(_loc3_)
                  {
                     addr296:
                     this.currentState = "normal";
                     if(!(_loc4_ && _loc1_))
                     {
                        §§goto(addr306);
                     }
                  }
                  §§goto(addr406);
               }
               addr313:
               this.addEventListener("click",this.___SideMenueArchCategoryItemRenderer_ItemRenderer1_click);
               if(!(_loc4_ && _loc1_))
               {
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
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               §§goto(addr406);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(_loc3_ || _loc1_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!_loc4_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc3_ || _loc2_)
                        {
                           super();
                           if(!_loc4_)
                           {
                              mx_internal::_document = this;
                              if(_loc4_)
                              {
                              }
                              §§goto(addr406);
                           }
                           §§goto(addr296);
                        }
                     }
                     §§goto(addr276);
                  }
                  §§push(§§newactivation());
                  if(_loc4_ && _loc3_)
                  {
                  }
                  addr138:
                  §§pop().§§slot[3] = this;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(_watcherSetupUtil == null)
                     {
                        if(_loc3_ || _loc1_)
                        {
                           §§push(§§newactivation());
                           if(!(_loc4_ && _loc1_))
                           {
                              §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_architectBook_ui_components_SideMenueArchCategoryItemRendererWatcherSetupUtil");
                              if(!_loc4_)
                              {
                                 §§push(§§newactivation());
                                 if(_loc3_)
                                 {
                                    §§pop().§§slot[5]["init"](null);
                                    if(_loc4_ && _loc2_)
                                    {
                                    }
                                 }
                              }
                           }
                           §§goto(addr406);
                        }
                        §§goto(addr313);
                     }
                     §§goto(addr193);
                  }
                  §§goto(addr406);
               }
               §§goto(addr306);
            }
            addr112:
            §§push(§§newactivation());
            if(!(_loc4_ && _loc3_))
            {
               §§pop().§§slot[2] = [];
               if(!(_loc4_ && _loc2_))
               {
                  §§push(§§newactivation());
                  if(!(_loc4_ && _loc1_))
                  {
                     §§goto(addr138);
                  }
               }
               §§goto(addr204);
            }
            §§goto(addr406);
         }
         §§pop().§§slot[1] = this._SideMenueArchCategoryItemRenderer_bindingsSetup();
         if(!_loc4_)
         {
            §§goto(addr112);
         }
         §§goto(addr193);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            SideMenueArchCategoryItemRenderer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && Boolean(this)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                     return;
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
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
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            setStyle("rollOverColor",7295819);
            if(_loc2_)
            {
            }
            §§goto(addr25);
         }
         setStyle("selectionColor",13670794);
         addr25:
      }
      
      private function checkResetToIndex(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(this.currentState == "selected")
            {
               if(_loc3_ && _loc2_)
               {
               }
            }
            §§goto(addr45);
         }
         dispatchEvent(new Event("CloseDetailView_Event",true,true));
         addr45:
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:SideMenueArchCategoryVO = null;
         if(_loc4_)
         {
            super.data = param1;
            if(_loc4_ || Boolean(this))
            {
            }
            §§goto(addr30);
         }
         if(param1)
         {
            addr30:
            _loc2_ = param1 as SideMenueArchCategoryVO;
            if(_loc4_)
            {
               this.newItem.visible = this.newItem.includeInLayout = _loc2_.isNew;
               if(_loc4_)
               {
                  this.visual.source = _loc2_.visual;
                  if(!_loc5_)
                  {
                     this.visualActive.source = _loc2_.visualActive;
                     if(_loc4_ || Boolean(this))
                     {
                        this.visualIcon.source = _loc2_.visualIcon;
                        if(_loc5_)
                        {
                        }
                        addr91:
                        this.ImageContainer.toolTip = _loc2_.tooltip;
                        if(_loc5_ && Boolean(_loc2_))
                        {
                        }
                     }
                     this.selectionRing.source = _loc2_.selectionRing;
                     if(_loc4_)
                     {
                        §§goto(addr91);
                     }
                  }
                  addr127:
                  this.enabled = _loc2_.enable;
               }
               §§goto(addr131);
            }
            this.visible = this.includeInLayout = _loc2_.visible;
            if(_loc4_ || Boolean(param1))
            {
               §§goto(addr127);
            }
            §§goto(addr131);
         }
         addr131:
      }
      
      override protected function stateChanged(param1:String, param2:String, param3:Boolean) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!(_loc4_ && Boolean(this)))
         {
            super.stateChanged(param1,param2,param3);
            if(_loc4_ && Boolean(this))
            {
            }
            §§goto(addr99);
         }
         if(param1 == "selected")
         {
            if(_loc5_ || param3)
            {
               §§push(this.newItem);
               if(_loc5_ || Boolean(param1))
               {
                  if(§§pop().visible)
                  {
                     if(!(_loc4_ && Boolean(param2)))
                     {
                        §§push(this.newItem);
                        if(_loc5_ || Boolean(this))
                        {
                        }
                        addr98:
                        §§pop().includeInLayout = false;
                        addr97:
                     }
                  }
               }
               §§push(false);
               if(_loc5_)
               {
                  §§pop().visible = §§pop();
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§goto(addr97);
                     §§push(this.newItem);
                  }
               }
               §§goto(addr98);
            }
         }
         addr99:
      }
      
      private function _SideMenueArchCategoryItemRenderer_TransformOffsets1_i() : TransformOffsets
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:TransformOffsets = new TransformOffsets();
         if(_loc2_)
         {
            this.offsets = _loc1_;
            if(_loc2_ || _loc2_)
            {
               BindingManager.executeBindings(this,"offsets",this.offsets);
            }
         }
         return _loc1_;
      }
      
      private function _SideMenueArchCategoryItemRenderer_Transition1_c() : Transition
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Transition = new Transition();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.fromState = "*";
            if(_loc3_)
            {
            }
            §§goto(addr54);
         }
         _loc1_.toState = "hovered";
         if(_loc3_ || _loc2_)
         {
            §§goto(addr54);
         }
         addr54:
         _loc1_.autoReverse = false;
         if(_loc3_)
         {
            _loc1_.effect = this._SideMenueArchCategoryItemRenderer_Animate1_i();
         }
         return _loc1_;
      }
      
      private function _SideMenueArchCategoryItemRenderer_Animate1_i() : Animate
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Animate = new Animate();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.duration = 200;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.motionPaths = new <MotionPath>[this._SideMenueArchCategoryItemRenderer_SimpleMotionPath1_c()];
               if(!_loc2_)
               {
                  this._SideMenueArchCategoryItemRenderer_Animate1 = _loc1_;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               BindingManager.executeBindings(this,"_SideMenueArchCategoryItemRenderer_Animate1",this._SideMenueArchCategoryItemRenderer_Animate1);
            }
         }
         return _loc1_;
      }
      
      private function _SideMenueArchCategoryItemRenderer_SimpleMotionPath1_c() : SimpleMotionPath
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SimpleMotionPath = new SimpleMotionPath();
         if(_loc2_)
         {
            _loc1_.property = "x";
         }
         return _loc1_;
      }
      
      private function _SideMenueArchCategoryItemRenderer_Transition2_c() : Transition
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Transition = new Transition();
         if(!_loc3_)
         {
            _loc1_.fromState = "selected";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.toState = "normal";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.autoReverse = false;
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr67);
            }
         }
         _loc1_.effect = this._SideMenueArchCategoryItemRenderer_Animate2_i();
         addr67:
         return _loc1_;
      }
      
      private function _SideMenueArchCategoryItemRenderer_Animate2_i() : Animate
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Animate = new Animate();
         if(!_loc3_)
         {
            _loc1_.duration = 200;
            if(_loc2_)
            {
            }
            §§goto(addr74);
         }
         _loc1_.motionPaths = new <MotionPath>[this._SideMenueArchCategoryItemRenderer_SimpleMotionPath2_c()];
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            this._SideMenueArchCategoryItemRenderer_Animate2 = _loc1_;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr74);
         }
         BindingManager.executeBindings(this,"_SideMenueArchCategoryItemRenderer_Animate2",this._SideMenueArchCategoryItemRenderer_Animate2);
         addr74:
         return _loc1_;
      }
      
      private function _SideMenueArchCategoryItemRenderer_SimpleMotionPath2_c() : SimpleMotionPath
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SimpleMotionPath = new SimpleMotionPath();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.property = "x";
         }
         return _loc1_;
      }
      
      private function _SideMenueArchCategoryItemRenderer_Transition3_c() : Transition
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Transition = new Transition();
         if(!_loc2_)
         {
            _loc1_.fromState = "hovered";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.toState = "normal";
               if(_loc2_)
               {
               }
            }
            _loc1_.autoReverse = false;
            if(!_loc2_)
            {
               _loc1_.effect = this._SideMenueArchCategoryItemRenderer_Animate3_i();
            }
         }
         return _loc1_;
      }
      
      private function _SideMenueArchCategoryItemRenderer_Animate3_i() : Animate
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Animate = new Animate();
         if(!_loc3_)
         {
            _loc1_.duration = 200;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr63);
         }
         _loc1_.motionPaths = new <MotionPath>[this._SideMenueArchCategoryItemRenderer_SimpleMotionPath3_c()];
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr63);
         }
         addr63:
         this._SideMenueArchCategoryItemRenderer_Animate3 = _loc1_;
         if(!_loc3_)
         {
            BindingManager.executeBindings(this,"_SideMenueArchCategoryItemRenderer_Animate3",this._SideMenueArchCategoryItemRenderer_Animate3);
         }
         return _loc1_;
      }
      
      private function _SideMenueArchCategoryItemRenderer_SimpleMotionPath3_c() : SimpleMotionPath
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SimpleMotionPath = new SimpleMotionPath();
         if(_loc2_)
         {
            _loc1_.property = "x";
         }
         return _loc1_;
      }
      
      private function _SideMenueArchCategoryItemRenderer_Group1_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.mxmlContent = [this._SideMenueArchCategoryItemRenderer_Image1_i(),this._SideMenueArchCategoryItemRenderer_Image2_i(),this._SideMenueArchCategoryItemRenderer_Image3_i(),this._SideMenueArchCategoryItemRenderer_Image4_i()];
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.id = "ImageContainer";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  addr76:
                  this.ImageContainer = _loc1_;
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr92);
            }
            _loc1_.document = this;
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr76);
            }
            §§goto(addr92);
         }
         BindingManager.executeBindings(this,"ImageContainer",this.ImageContainer);
         addr92:
         return _loc1_;
      }
      
      private function _SideMenueArchCategoryItemRenderer_Image1_i() : Image
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Image = new Image();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.source = "";
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
               }
               addr52:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr84);
               }
               §§goto(addr74);
            }
            _loc1_.verticalCenter = 0;
            if(_loc3_)
            {
            }
            addr74:
            this.visual = _loc1_;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr84);
         }
         _loc1_.id = "visual";
         if(_loc3_)
         {
            §§goto(addr52);
         }
         addr84:
         BindingManager.executeBindings(this,"visual",this.visual);
         return _loc1_;
      }
      
      private function _SideMenueArchCategoryItemRenderer_Image2_i() : Image
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Image = new Image();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.visible = false;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.source = "";
               if(_loc3_ || Boolean(this))
               {
               }
               addr57:
               _loc1_.verticalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.id = "visualActive";
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr104);
               }
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.document = this;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr104);
               }
            }
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
               §§goto(addr57);
            }
            §§goto(addr104);
         }
         this.visualActive = _loc1_;
         if(_loc3_)
         {
            §§goto(addr104);
         }
         addr104:
         BindingManager.executeBindings(this,"visualActive",this.visualActive);
         return _loc1_;
      }
      
      private function _SideMenueArchCategoryItemRenderer_Image3_i() : Image
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Image = new Image();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.source = "";
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
                  _loc1_.verticalCenter = 0;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.id = "visualIcon";
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
                  addr88:
                  this.visualIcon = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr99);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               addr99:
               return _loc1_;
            }
            §§goto(addr88);
         }
         BindingManager.executeBindings(this,"visualIcon",this.visualIcon);
         §§goto(addr88);
      }
      
      private function _SideMenueArchCategoryItemRenderer_Image4_i() : Image
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Image = new Image();
         if(!_loc3_)
         {
            _loc1_.visible = false;
            if(_loc3_ && _loc3_)
            {
            }
            addr93:
            BindingManager.executeBindings(this,"selectionRing",this.selectionRing);
            §§goto(addr99);
         }
         _loc1_.source = "";
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_)
               {
                  _loc1_.id = "selectionRing";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  addr99:
                  return _loc1_;
               }
            }
         }
         this.selectionRing = _loc1_;
         if(_loc2_ || _loc3_)
         {
         }
         §§goto(addr93);
      }
      
      private function _SideMenueArchCategoryItemRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaBmpSourceName = "symbol_new_small";
            if(_loc2_)
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(!_loc3_)
               {
                  _loc1_.right = 0;
                  if(_loc2_)
                  {
                     _loc1_.top = 0;
                     if(_loc2_)
                     {
                     }
                  }
               }
               addr56:
               _loc1_.visible = false;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.id = "newItem";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                     addr98:
                     this.newItem = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
                  _loc1_.document = this;
                  if(_loc2_ || _loc3_)
                  {
                     §§goto(addr98);
                  }
               }
               BindingManager.executeBindings(this,"newItem",this.newItem);
            }
            _loc1_.includeInLayout = false;
            if(_loc2_)
            {
               §§goto(addr56);
            }
            §§goto(addr98);
         }
         return _loc1_;
      }
      
      public function ___SideMenueArchCategoryItemRenderer_ItemRenderer1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.init();
         }
      }
      
      public function ___SideMenueArchCategoryItemRenderer_ItemRenderer1_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.checkResetToIndex(param1);
         }
      }
      
      private function _SideMenueArchCategoryItemRenderer_bindingsSetup() : Array
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Array = [];
         if(!(_loc2_ && _loc2_))
         {
            _loc1_[0] = new Binding(this,null,null,"_SideMenueArchCategoryItemRenderer_Animate1.target","offsets");
            if(_loc3_ || _loc2_)
            {
               _loc1_[1] = new Binding(this,null,null,"_SideMenueArchCategoryItemRenderer_Animate2.target","offsets");
               if(_loc2_)
               {
               }
            }
            §§goto(addr77);
         }
         _loc1_[2] = new Binding(this,null,null,"_SideMenueArchCategoryItemRenderer_Animate3.target","offsets");
         addr77:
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
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._2008488570ImageContainer = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"ImageContainer",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr65);
            }
         }
         addr73:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1844889811newItem = param1;
                  if(!(_loc4_ && Boolean(this)))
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"newItem",_loc2_,param1));
         addr67:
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._1548407232offsets = param1;
                  if(_loc4_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"offsets",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr60);
                  }
               }
            }
         }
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1039378908selectionRing = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"selectionRing",_loc2_,param1));
            }
         }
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
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(this))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"visual",_loc2_,param1));
                  }
               }
            }
            §§goto(addr73);
         }
         this._816216256visual = param1;
         if(_loc4_)
         {
            §§goto(addr54);
         }
         addr73:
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
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1073447526visualActive = param1;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"visualActive",_loc2_,param1));
            }
         }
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._320432167visualIcon = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"visualIcon",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
   }
}

