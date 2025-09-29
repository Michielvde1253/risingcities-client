package net.bigpoint.cityrama.view.common.skins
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
   import mx.events.EffectEvent;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.states.SetProperty;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import spark.components.DataGrid;
   import spark.components.DataGroup;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.core.NavigationUnit;
   import spark.effects.Animate;
   import spark.effects.animation.MotionPath;
   import spark.effects.animation.SimpleMotionPath;
   import spark.layouts.TileLayout;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class GridSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _385593099dataGroup:DataGroup;
      
      private var _721040133motionPath:SimpleMotionPath;
      
      private var _599151817scrollAnimation:Animate;
      
      private var _75450170scrollLeftButton:DynamicImageButton;
      
      private var _1993162593scrollRightButton:DynamicImageButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:DataGrid;
      
      public function GridSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_ || _loc3_)
         {
            §§push(null);
            if(!_loc3_)
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc4_)
               {
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                  }
                  addr137:
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_common_skins_GridSkinWatcherSetupUtil");
                  if(!_loc3_)
                  {
                     §§push(§§newactivation());
                     if(!(_loc3_ && Boolean(this)))
                     {
                        addr152:
                        §§pop().§§slot[5]["init"](null);
                        if(!(_loc3_ && _loc2_))
                        {
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return GridSkin[param1];
                           },bindings,watchers);
                           addr169:
                           if(_loc3_)
                           {
                           }
                           addr231:
                           this.minWidth = 112;
                           addr253:
                           if(!_loc3_)
                           {
                              addr236:
                              this.blendMode = "normal";
                              if(!_loc3_)
                              {
                                 this.mxmlContent = [this._GridSkin_HGroup1_c()];
                                 if(_loc4_)
                                 {
                                    addr248:
                                    this.currentState = "normal";
                                    if(_loc3_)
                                    {
                                    }
                                 }
                              }
                              addr301:
                              §§push(§§newactivation());
                           }
                           this._GridSkin_Animate1_i();
                           if(!(_loc3_ && _loc3_))
                           {
                              this.addEventListener("creationComplete",this.___GridSkin_SparkSkin1_creationComplete);
                              if(_loc3_ && _loc2_)
                              {
                              }
                           }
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
                           if(!_loc3_)
                           {
                              §§goto(addr301);
                           }
                        }
                        addr305:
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
                                       if(!(_loc4_ || _loc3_))
                                       {
                                          continue loop0;
                                       }
                                       §§push(§§newactivation());
                                       if(_loc3_ && _loc3_)
                                       {
                                          continue loop1;
                                       }
                                       §§push(§§pop().§§slot[4]);
                                       if(_loc3_)
                                       {
                                          break;
                                       }
                                       §§push(uint(§§pop() + 1));
                                       if(!(_loc4_ || _loc1_))
                                       {
                                          break;
                                       }
                                       §§push(§§newactivation());
                                       if(_loc3_ && _loc2_)
                                       {
                                          continue;
                                       }
                                       §§pop().§§slot[4] = §§pop();
                                       if(_loc4_ || _loc2_)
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
                     addr302:
                     §§pop().§§slot[4] = 0;
                     §§goto(addr305);
                  }
                  mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                  if(_loc4_ || _loc3_)
                  {
                  }
                  §§goto(addr305);
               }
               addr209:
               mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
               if(_loc4_ || _loc3_)
               {
                  §§goto(addr231);
               }
               §§goto(addr301);
            }
            addr39:
            §§pop().§§slot[3] = §§pop();
            if(!(_loc3_ && _loc1_))
            {
               §§push(§§newactivation());
               if(_loc4_)
               {
                  addr52:
                  §§pop().§§slot[5] = null;
                  if(!_loc3_)
                  {
                     this.mx_internal::_bindings = [];
                     if(_loc4_)
                     {
                        this.mx_internal::_watchers = [];
                        if(_loc4_)
                        {
                           this.mx_internal::_bindingsByDestination = {};
                           if(_loc3_)
                           {
                           }
                           §§goto(addr248);
                        }
                        §§goto(addr209);
                     }
                     this.mx_internal::_bindingsBeginWithWord = {};
                     if(_loc3_ && _loc3_)
                     {
                     }
                     §§goto(addr253);
                  }
                  §§goto(addr236);
               }
               addr119:
               §§pop().§§slot[3] = this;
               if(_loc4_)
               {
                  addr124:
                  if(_watcherSetupUtil == null)
                  {
                     if(_loc4_ || _loc1_)
                     {
                        §§push(§§newactivation());
                        if(!_loc3_)
                        {
                           §§goto(addr137);
                        }
                        §§goto(addr302);
                     }
                     §§goto(addr137);
                  }
               }
               §§goto(addr169);
            }
            super();
            if(!(_loc3_ && _loc3_))
            {
               mx_internal::_document = this;
               if(!_loc3_)
               {
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§pop().§§slot[1] = this._GridSkin_bindingsSetup();
                     if(_loc4_)
                     {
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr137);
                  }
                  §§pop().§§slot[2] = [];
                  if(_loc4_)
                  {
                     §§push(§§newactivation());
                     if(!_loc3_)
                     {
                        §§goto(addr119);
                     }
                     §§goto(addr152);
                  }
               }
               §§goto(addr236);
            }
            §§goto(addr124);
         }
         §§push(null);
         if(_loc4_)
         {
            §§goto(addr39);
         }
         §§goto(addr52);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            GridSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr58);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_ || _loc3_)
            {
               return;
            }
         }
         addr58:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      public function scrollToPosition(param1:uint) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Number = Number(this.dataGroup.layout.getHorizontalScrollPositionDelta(param1));
         if(!_loc3_)
         {
            §§push(_loc2_ == 0);
            if(!_loc3_)
            {
               §§push(!§§pop());
               if(!(_loc3_ && Boolean(param1)))
               {
                  if(§§pop())
                  {
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
                  addr71:
                  if(§§pop())
                  {
                     if(_loc4_)
                     {
                        this.motionPath.valueBy = _loc2_;
                        if(!_loc3_)
                        {
                           addr80:
                           this.scrollAnimation.play();
                        }
                     }
                  }
               }
            }
            §§pop();
            if(!(_loc3_ && Boolean(param1)))
            {
               §§goto(addr71);
               §§push(!this.scrollAnimation.isPlaying);
            }
            §§goto(addr80);
         }
      }
      
      private function scrollAnimation_effectStart() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this.dataGroup.mouseChildren = false;
         }
      }
      
      private function scrollAnimation_effectEnd() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.dataGroup.mouseChildren = true;
            if(_loc2_)
            {
            }
            §§goto(addr23);
         }
         this.checkScroll();
         addr23:
      }
      
      private function creationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.scrollAnimation.target = this.dataGroup.layout;
            if(_loc1_)
            {
            }
            §§goto(addr44);
         }
         this.scrollToPosition(NavigationUnit.HOME);
         if(!(_loc1_ && _loc1_))
         {
            this.checkScroll();
         }
         addr44:
      }
      
      private function checkScroll(param1:FlexEvent = null) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc2_:Vector.<int> = this.dataGroup.getItemIndicesInView();
         var _loc3_:Object = this.dataGroup.getElementAt(0);
         var _loc4_:Object = this.dataGroup.getElementAt(this.dataGroup.numElements - 1);
         if(!_loc7_)
         {
            if(this.dataGroup.numElements > 10)
            {
               addr142:
               if(_loc6_ || Boolean(param1))
               {
                  if(_loc3_)
                  {
                     if(_loc7_)
                     {
                     }
                     §§goto(addr154);
                  }
                  addr86:
                  if(_loc4_)
                  {
                     if(!(_loc7_ && Boolean(this)))
                     {
                        §§push(this.scrollRightButton);
                        if(_loc6_ || Boolean(param1))
                        {
                           §§push(!this.dataGroup.scrollRect.containsRect(_loc4_.getBounds(this.dataGroup)));
                           if(!_loc7_)
                           {
                              §§pop().visible = §§pop();
                              if(_loc6_ || Boolean(_loc3_))
                              {
                              }
                           }
                           §§goto(addr154);
                        }
                        §§goto(addr134);
                     }
                  }
                  else
                  {
                     §§push(this.scrollRightButton);
                  }
                  addr134:
                  §§pop().visible = §§pop();
                  if(_loc6_ || Boolean(_loc3_))
                  {
                  }
                  addr154:
                  return;
                  §§push(true);
               }
               §§goto(addr154);
            }
            else
            {
               §§push(this.scrollLeftButton);
            }
            addr153:
            §§pop().visible = this.scrollRightButton.visible = false;
            addr145:
            §§goto(addr154);
         }
         §§push(this.scrollLeftButton);
         if(!(_loc7_ && Boolean(param1)))
         {
            §§push(!this.dataGroup.scrollRect.containsRect(_loc3_.getBounds(this.dataGroup)));
            if(!(_loc7_ && Boolean(this)))
            {
               §§pop().visible = §§pop();
               if(_loc6_)
               {
                  §§goto(addr86);
               }
               §§goto(addr142);
            }
            §§goto(addr154);
         }
         else
         {
            §§goto(addr145);
         }
      }
      
      private function _GridSkin_Animate1_i() : Animate
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Animate = new Animate();
         if(_loc2_)
         {
            _loc1_.duration = 500;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr56);
         }
         _loc1_.motionPaths = new <MotionPath>[this._GridSkin_SimpleMotionPath1_i()];
         if(_loc2_ || Boolean(this))
         {
            addr56:
            _loc1_.addEventListener("effectStart",this.__scrollAnimation_effectStart);
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.addEventListener("effectEnd",this.__scrollAnimation_effectEnd);
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr92);
            }
            this.scrollAnimation = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr92);
         }
         addr92:
         BindingManager.executeBindings(this,"scrollAnimation",this.scrollAnimation);
         return _loc1_;
      }
      
      private function _GridSkin_SimpleMotionPath1_i() : SimpleMotionPath
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SimpleMotionPath = new SimpleMotionPath();
         if(_loc2_)
         {
            _loc1_.property = "horizontalScrollPosition";
            if(_loc2_)
            {
               this.motionPath = _loc1_;
               if(_loc2_ || _loc3_)
               {
               }
            }
            §§goto(addr47);
         }
         BindingManager.executeBindings(this,"motionPath",this.motionPath);
         addr47:
         return _loc1_;
      }
      
      public function __scrollAnimation_effectStart(param1:EffectEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.scrollAnimation_effectStart();
         }
      }
      
      public function __scrollAnimation_effectEnd(param1:EffectEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this.scrollAnimation_effectEnd();
         }
      }
      
      private function _GridSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ && _loc3_)
               {
               }
               addr52:
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._GridSkin_VGroup1_c(),this._GridSkin_DataGroup1_i(),this._GridSkin_VGroup2_c()];
                  if(_loc3_ || _loc2_)
                  {
                  }
                  addr85:
                  _loc1_.document = this;
               }
               §§goto(addr88);
            }
            §§goto(addr80);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr52);
         }
         addr80:
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr85);
            }
         }
         addr88:
         return _loc1_;
      }
      
      private function _GridSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                     _loc1_.width = 41;
                     if(_loc3_)
                     {
                     }
                  }
                  addr63:
                  _loc1_.mxmlContent = [this._GridSkin_DynamicImageButton1_i()];
                  if(_loc2_)
                  {
                  }
                  _loc1_.document = this;
               }
               _loc1_.left = -5;
               if(_loc3_)
               {
               }
               §§goto(addr63);
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr63);
            }
         }
         addr78:
         return _loc1_;
      }
      
      private function _GridSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_)
         {
            _loc1_.styleName = "listLeft";
            if(_loc2_)
            {
               _loc1_.addEventListener("click",this.__scrollLeftButton_click);
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.id = "scrollLeftButton";
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               addr70:
               _loc1_.document = this;
               if(!(_loc3_ && Boolean(this)))
               {
                  addr80:
                  this.scrollLeftButton = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
               BindingManager.executeBindings(this,"scrollLeftButton",this.scrollLeftButton);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  §§goto(addr70);
               }
            }
            §§goto(addr80);
         }
         return _loc1_;
      }
      
      public function __scrollLeftButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.scrollToPosition(NavigationUnit.PAGE_LEFT);
         }
      }
      
      private function _GridSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DataGroup = new DataGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.focusEnabled = false;
                  if(_loc2_)
                  {
                  }
               }
               addr107:
               this.dataGroup = _loc1_;
               if(!(_loc2_ && Boolean(this)))
               {
                  addr117:
                  BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
               }
               §§goto(addr123);
            }
            _loc1_.layout = this._GridSkin_TileLayout1_c();
            if(!_loc2_)
            {
               _loc1_.addEventListener("updateComplete",this.__dataGroup_updateComplete);
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.id = "dataGroup";
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr123);
               }
            }
            §§goto(addr117);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               _loc1_.document = this;
               if(_loc2_ && _loc3_)
               {
               }
            }
            addr123:
            return _loc1_;
         }
         §§goto(addr107);
      }
      
      private function _GridSkin_TileLayout1_c() : TileLayout
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TileLayout = new TileLayout();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.useVirtualLayout = false;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.verticalGap = 8;
               if(!_loc2_)
               {
                  _loc1_.horizontalGap = 8;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.requestedRowCount = 2;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     §§goto(addr97);
                  }
                  _loc1_.columnWidth = 120;
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.orientation = "columns";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.rowHeight = 150;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr97);
            }
         }
         _loc1_.clipAndEnableScrolling = true;
         addr97:
         return _loc1_;
      }
      
      public function __dataGroup_updateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this.checkScroll();
         }
      }
      
      private function _GridSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.width = 41;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr94);
               }
            }
         }
         _loc1_.verticalAlign = "middle";
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._GridSkin_DynamicImageButton2_i()];
            if(_loc3_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr94);
         }
         _loc1_.document = this;
         addr94:
         return _loc1_;
      }
      
      private function _GridSkin_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_)
         {
            _loc1_.styleName = "listRight";
            if(_loc2_)
            {
               _loc1_.addEventListener("click",this.__scrollRightButton_click);
               if(!_loc3_)
               {
                  _loc1_.id = "scrollRightButton";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           _loc1_.document = this;
                           if(_loc2_ || Boolean(_loc1_))
                           {
                           }
                        }
                     }
                     this.scrollRightButton = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            BindingManager.executeBindings(this,"scrollRightButton",this.scrollRightButton);
         }
         return _loc1_;
      }
      
      public function __scrollRightButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.scrollToPosition(NavigationUnit.PAGE_RIGHT);
         }
      }
      
      public function ___GridSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.creationComplete();
         }
      }
      
      private function _GridSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc2_ && _loc2_))
         {
            §§pop().§§slot[1] = [];
            if(_loc3_ || _loc1_)
            {
               §§push(§§newactivation());
               if(!_loc2_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_)
                  {
                     §§push(0);
                     if(_loc3_ || _loc3_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():String
                        {
                           var _loc1_:* = getStyle("tooltipScrollLeft");
                           return _loc1_ == undefined ? null : String(_loc1_);
                        },null,"scrollLeftButton.toolTip");
                        if(_loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc2_ && _loc2_)
                           {
                           }
                        }
                     }
                     addr85:
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = getStyle("tooltipScrollRight");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"scrollRightButton.toolTip");
                  }
                  addr84:
                  §§goto(addr85);
                  §§push(1);
               }
               §§push(§§pop().§§slot[1]);
               if(!_loc2_)
               {
                  §§goto(addr84);
               }
               §§goto(addr94);
            }
            §§push(§§newactivation());
         }
         addr94:
         §§pop().§§slot[1];
         return §§pop();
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
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
               }
               addr59:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     addr70:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._385593099dataGroup = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§goto(addr59);
         }
         §§goto(addr70);
      }
      
      [Bindable(event="propertyChange")]
      public function get motionPath() : SimpleMotionPath
      {
         return this._721040133motionPath;
      }
      
      public function set motionPath(param1:SimpleMotionPath) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._721040133motionPath;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._721040133motionPath = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"motionPath",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollAnimation() : Animate
      {
         return this._599151817scrollAnimation;
      }
      
      public function set scrollAnimation(param1:Animate) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._599151817scrollAnimation;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._599151817scrollAnimation = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollAnimation",_loc2_,param1));
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollLeftButton() : DynamicImageButton
      {
         return this._75450170scrollLeftButton;
      }
      
      public function set scrollLeftButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._75450170scrollLeftButton;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && _loc3_)
               {
               }
               addr59:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollLeftButton",_loc2_,param1));
                  }
               }
            }
            §§goto(addr73);
         }
         this._75450170scrollLeftButton = param1;
         if(_loc4_ || _loc3_)
         {
            §§goto(addr59);
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollRightButton() : DynamicImageButton
      {
         return this._1993162593scrollRightButton;
      }
      
      public function set scrollRightButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1993162593scrollRightButton;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollRightButton",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._1993162593scrollRightButton = param1;
         if(_loc3_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr64);
               }
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : DataGrid
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:DataGrid) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
               }
            }
         }
      }
   }
}

