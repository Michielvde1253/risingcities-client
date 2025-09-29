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
   
   public class GridSkinFriendBook4 extends SparkSkin implements IBindingClient, IStateClient2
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
      
      public function GridSkinFriendBook4()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(!_loc3_)
         {
            §§push(null);
            if(_loc4_)
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc4_)
               {
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                     §§push(null);
                     if(_loc4_ || Boolean(this))
                     {
                     }
                     addr52:
                     §§pop().§§slot[5] = §§pop();
                     if(_loc4_)
                     {
                        this.mx_internal::_bindings = [];
                        if(_loc4_)
                        {
                           this.mx_internal::_watchers = [];
                           if(!(_loc3_ && Boolean(this)))
                           {
                              this.mx_internal::_bindingsByDestination = {};
                              if(_loc4_ || _loc2_)
                              {
                                 this.mx_internal::_bindingsBeginWithWord = {};
                                 if(_loc4_)
                                 {
                                 }
                                 addr244:
                                 mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                 if(_loc3_)
                                 {
                                 }
                                 addr329:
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
                                 if(_loc4_ || _loc2_)
                                 {
                                    addr361:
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
                                                   if(!(_loc4_ || _loc2_))
                                                   {
                                                      continue loop2;
                                                   }
                                                }
                                                §§push(§§newactivation());
                                                if(!_loc3_)
                                                {
                                                   §§pop().§§slot[4] = §§pop();
                                                   if(_loc3_ && Boolean(this))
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
                              addr317:
                              this.addEventListener("creationComplete",this.___GridSkinFriendBook4_SparkSkin1_creationComplete);
                              if(_loc4_ || _loc2_)
                              {
                                 §§goto(addr329);
                              }
                              §§goto(addr361);
                           }
                           addr169:
                           §§push(§§newactivation());
                           if(_loc4_)
                           {
                              §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_common_skins_GridSkinFriendBook4WatcherSetupUtil");
                              if(!_loc3_)
                              {
                                 addr179:
                                 §§push(§§newactivation());
                                 if(!(_loc3_ && _loc2_))
                                 {
                                    addr187:
                                    §§pop().§§slot[5]["init"](null);
                                    if(_loc4_ || Boolean(this))
                                    {
                                       addr211:
                                       _watcherSetupUtil.setup(this,function(param1:String):*
                                       {
                                          return target[param1];
                                       },function(param1:String):*
                                       {
                                          return GridSkinFriendBook4[param1];
                                       },bindings,watchers);
                                       if(_loc4_ || Boolean(this))
                                       {
                                          mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                          if(!_loc3_)
                                          {
                                             §§goto(addr244);
                                          }
                                          §§goto(addr317);
                                       }
                                    }
                                    addr298:
                                    this.currentState = "normal";
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       addr308:
                                       this._GridSkinFriendBook4_Animate1_i();
                                       if(!(_loc3_ && _loc1_))
                                       {
                                          §§goto(addr317);
                                       }
                                       §§goto(addr361);
                                    }
                                    §§goto(addr244);
                                 }
                              }
                              addr286:
                              this.mxmlContent = [this._GridSkinFriendBook4_HGroup1_c()];
                              if(!(_loc3_ && _loc3_))
                              {
                                 §§goto(addr298);
                              }
                              §§goto(addr244);
                           }
                        }
                        this.minWidth = 110;
                        if(_loc4_ || _loc1_)
                        {
                           addr271:
                           this.maxWidth = 132;
                           if(_loc4_)
                           {
                           }
                           §§goto(addr286);
                        }
                        this.blendMode = "normal";
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§goto(addr286);
                        }
                        §§goto(addr308);
                     }
                     super();
                     if(!(_loc3_ && _loc1_))
                     {
                        mx_internal::_document = this;
                        if(!(_loc3_ && _loc1_))
                        {
                           §§push(§§newactivation());
                           if(_loc4_)
                           {
                           }
                           addr131:
                           §§pop().§§slot[2] = [];
                           if(_loc4_ || _loc3_)
                           {
                              §§push(§§newactivation());
                              if(_loc4_ || _loc3_)
                              {
                                 §§pop().§§slot[3] = this;
                                 if(_loc4_ || Boolean(this))
                                 {
                                    if(_watcherSetupUtil == null)
                                    {
                                       if(!(_loc3_ && _loc2_))
                                       {
                                          §§goto(addr169);
                                       }
                                    }
                                    §§goto(addr211);
                                 }
                              }
                              §§goto(addr187);
                           }
                           §§goto(addr179);
                        }
                        §§goto(addr244);
                     }
                     §§goto(addr271);
                  }
                  §§pop().§§slot[4] = 0;
                  §§goto(addr244);
               }
               addr48:
               §§push(§§newactivation());
               if(!_loc3_)
               {
                  §§goto(addr52);
                  §§push(null);
               }
            }
            §§pop().§§slot[3] = §§pop();
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr48);
            }
            §§goto(addr361);
         }
         §§pop().§§slot[1] = this._GridSkinFriendBook4_bindingsSetup();
         if(_loc4_ || Boolean(this))
         {
            §§push(§§newactivation());
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr131);
            }
            §§goto(addr187);
         }
         §§goto(addr211);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            GridSkinFriendBook4._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr44);
            }
            this.__moduleFactoryInitialized = true;
            addr44:
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      public function scrollToPosition(param1:uint) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Number = Number(this.dataGroup.layout.getHorizontalScrollPositionDelta(param1));
         if(!_loc4_)
         {
            §§push(_loc2_ == 0);
            if(!_loc4_)
            {
               §§push(!§§pop());
               if(!_loc4_)
               {
                  if(§§pop())
                  {
                     if(_loc4_ && _loc3_)
                     {
                     }
                  }
               }
               §§pop();
               addr68:
               if(!_loc4_)
               {
                  §§push(!this.scrollAnimation.isPlaying);
               }
               this.motionPath.valueBy = _loc2_;
               if(_loc3_ || Boolean(param1))
               {
                  addr79:
                  this.scrollAnimation.play();
               }
            }
            if(§§pop())
            {
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr68);
               }
               §§goto(addr79);
            }
         }
      }
      
      private function scrollAnimation_effectStart() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.dataGroup.mouseChildren = false;
         }
      }
      
      private function scrollAnimation_effectEnd() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.dataGroup.mouseChildren = true;
            if(!(_loc1_ && _loc1_))
            {
               this.checkScroll();
            }
         }
      }
      
      private function creationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.scrollAnimation.target = this.dataGroup.layout;
            if(!(_loc1_ && Boolean(this)))
            {
               this.scrollToPosition(NavigationUnit.HOME);
               if(!(_loc1_ && Boolean(this)))
               {
                  this.checkScroll();
               }
            }
         }
      }
      
      private function checkScroll(param1:FlexEvent = null) : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc5_:Rectangle = null;
         var _loc6_:Rectangle = null;
         var _loc2_:Vector.<int> = this.dataGroup.getItemIndicesInView();
         var _loc3_:Object = this.dataGroup.getElementAt(0);
         var _loc4_:Object = this.dataGroup.getElementAt(this.dataGroup.numElements - 1);
         if(!(_loc8_ && Boolean(param1)))
         {
            if(this.dataGroup.numElements > 10)
            {
               if(!_loc8_)
               {
                  if(_loc3_)
                  {
                     if(_loc9_)
                     {
                        _loc5_ = this.dataGroup.scrollRect;
                        _loc6_ = _loc3_.getBounds(this.dataGroup);
                        if(!(_loc8_ && Boolean(_loc3_)))
                        {
                           this.scrollLeftButton.visible = !this.dataGroup.scrollRect.containsRect(_loc3_.getBounds(this.dataGroup));
                        }
                     }
                  }
                  if(_loc4_)
                  {
                     if(_loc9_)
                     {
                     }
                     addr141:
                  }
                  else
                  {
                     §§push(this.scrollRightButton);
                  }
                  addr138:
                  §§pop().visible = true;
                  addr137:
                  if(_loc9_)
                  {
                     §§goto(addr141);
                  }
               }
               addr134:
               §§goto(addr141);
            }
            else
            {
               this.scrollLeftButton.visible = this.scrollRightButton.visible = false;
            }
            §§goto(addr153);
         }
         §§push(this.scrollRightButton);
         if(_loc9_ || Boolean(this))
         {
            §§push(!this.dataGroup.scrollRect.containsRect(_loc4_.getBounds(this.dataGroup)));
            if(_loc9_ || Boolean(this))
            {
               §§pop().visible = §§pop();
               if(_loc9_)
               {
                  §§goto(addr134);
               }
               §§goto(addr141);
            }
            addr153:
            return;
         }
         §§goto(addr137);
         §§goto(addr138);
      }
      
      private function _GridSkinFriendBook4_Animate1_i() : Animate
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Animate = new Animate();
         if(!_loc3_)
         {
            _loc1_.duration = 500;
            if(_loc2_)
            {
               _loc1_.motionPaths = new <MotionPath>[this._GridSkinFriendBook4_SimpleMotionPath1_i()];
               if(_loc2_)
               {
                  _loc1_.addEventListener("effectStart",this.__scrollAnimation_effectStart);
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.addEventListener("effectEnd",this.__scrollAnimation_effectEnd);
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr82);
            }
         }
         this.scrollAnimation = _loc1_;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr82);
         }
         addr82:
         BindingManager.executeBindings(this,"scrollAnimation",this.scrollAnimation);
         return _loc1_;
      }
      
      private function _GridSkinFriendBook4_SimpleMotionPath1_i() : SimpleMotionPath
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SimpleMotionPath = new SimpleMotionPath();
         if(_loc2_ || _loc2_)
         {
            _loc1_.property = "horizontalScrollPosition";
            if(_loc2_)
            {
            }
            §§goto(addr41);
         }
         this.motionPath = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr41);
         }
         addr41:
         BindingManager.executeBindings(this,"motionPath",this.motionPath);
         return _loc1_;
      }
      
      public function __scrollAnimation_effectStart(param1:EffectEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.scrollAnimation_effectStart();
         }
      }
      
      public function __scrollAnimation_effectEnd(param1:EffectEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.scrollAnimation_effectEnd();
         }
      }
      
      private function _GridSkinFriendBook4_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.gap = -2;
            if(_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.percentWidth = 100;
                     if(_loc2_)
                     {
                     }
                     addr90:
                     _loc1_.document = this;
                  }
                  _loc1_.percentHeight = 100;
                  if(_loc3_)
                  {
                  }
                  addr80:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                        §§goto(addr90);
                     }
                  }
               }
            }
            _loc1_.mxmlContent = [this._GridSkinFriendBook4_VGroup1_c(),this._GridSkinFriendBook4_DataGroup1_i(),this._GridSkinFriendBook4_VGroup2_c()];
            if(!_loc2_)
            {
               §§goto(addr80);
            }
         }
         return _loc1_;
      }
      
      private function _GridSkinFriendBook4_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.horizontalAlign = "right";
            if(_loc2_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                  }
               }
            }
            _loc1_.width = 41;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.left = -5;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.mxmlContent = [this._GridSkinFriendBook4_DynamicImageButton1_i()];
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr98);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr98);
         }
         _loc1_.document = this;
         addr98:
         return _loc1_;
      }
      
      private function _GridSkinFriendBook4_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc3_)
         {
            _loc1_.styleName = "listLeft";
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr49);
         }
         _loc1_.addEventListener("click",this.__scrollLeftButton_click);
         if(!_loc2_)
         {
            _loc1_.id = "scrollLeftButton";
            if(!_loc2_)
            {
               addr49:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     addr54:
                     _loc1_.document = this;
                     if(_loc2_ && _loc2_)
                     {
                     }
                     §§goto(addr81);
                  }
               }
               this.scrollLeftButton = _loc1_;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr81);
            }
            addr81:
            BindingManager.executeBindings(this,"scrollLeftButton",this.scrollLeftButton);
            return _loc1_;
         }
         §§goto(addr54);
      }
      
      public function __scrollLeftButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.scrollToPosition(NavigationUnit.PAGE_LEFT);
         }
      }
      
      private function _GridSkinFriendBook4_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DataGroup = new DataGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.focusEnabled = false;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.layout = this._GridSkinFriendBook4_TileLayout1_c();
                     if(!_loc3_)
                     {
                        _loc1_.addEventListener("updateComplete",this.__dataGroup_updateComplete);
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                  }
                  _loc1_.id = "dataGroup";
                  if(_loc2_ || _loc2_)
                  {
                  }
                  addr91:
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               addr101:
               this.dataGroup = _loc1_;
               if(_loc2_)
               {
                  addr106:
                  BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
               }
            }
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr91);
            }
            §§goto(addr106);
         }
         §§goto(addr101);
      }
      
      private function _GridSkinFriendBook4_TileLayout1_c() : TileLayout
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:TileLayout = new TileLayout();
         if(_loc2_)
         {
            _loc1_.useVirtualLayout = false;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.verticalGap = 8;
               if(_loc2_)
               {
                  _loc1_.horizontalGap = 0;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr83);
               }
               §§goto(addr78);
            }
            addr73:
            _loc1_.columnWidth = 132;
            if(!_loc3_)
            {
               addr78:
               _loc1_.orientation = "columns";
               if(_loc3_)
               {
               }
               §§goto(addr83);
            }
            §§goto(addr88);
         }
         _loc1_.requestedRowCount = 2;
         if(_loc2_ || Boolean(this))
         {
            _loc1_.requestedColumnCount = 4;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr73);
            }
         }
         addr83:
         _loc1_.rowHeight = 160;
         if(!_loc3_)
         {
            addr88:
            _loc1_.clipAndEnableScrolling = true;
         }
         return _loc1_;
      }
      
      public function __dataGroup_updateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.checkScroll();
         }
      }
      
      private function _GridSkinFriendBook4_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
               _loc1_.width = 41;
               if(!_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr88);
            }
            _loc1_.mxmlContent = [this._GridSkinFriendBook4_DynamicImageButton2_i()];
            §§goto(addr56);
         }
         _loc1_.verticalAlign = "middle";
         if(!(_loc3_ && _loc2_))
         {
            addr56:
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                     addr85:
                     _loc1_.document = this;
                  }
               }
            }
            addr88:
            return _loc1_;
         }
         §§goto(addr85);
      }
      
      private function _GridSkinFriendBook4_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc3_)
         {
            _loc1_.styleName = "listRight";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.addEventListener("click",this.__scrollRightButton_click);
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr92);
            }
            _loc1_.id = "scrollRightButton";
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr76);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               addr76:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  addr81:
                  this.scrollRightButton = _loc1_;
                  if(_loc3_)
                  {
                     BindingManager.executeBindings(this,"scrollRightButton",this.scrollRightButton);
                  }
               }
               addr92:
               return _loc1_;
            }
         }
         §§goto(addr81);
      }
      
      public function __scrollRightButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.scrollToPosition(NavigationUnit.PAGE_RIGHT);
         }
      }
      
      public function ___GridSkinFriendBook4_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.creationComplete();
         }
      }
      
      private function _GridSkinFriendBook4_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_ || Boolean(this))
         {
            §§pop().§§slot[1] = [];
            if(_loc3_)
            {
               §§push(§§newactivation());
               if(!(_loc2_ && _loc2_))
               {
                  §§push(§§pop().§§slot[1]);
                  if(!(_loc2_ && _loc3_))
                  {
                     §§push(0);
                     if(!_loc2_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():String
                        {
                           var _loc1_:* = getStyle("tooltipScrollLeft");
                           return _loc1_ == undefined ? null : String(_loc1_);
                        },null,"scrollLeftButton.toolTip");
                        if(!(_loc2_ && _loc1_))
                        {
                           §§push(§§newactivation());
                           if(_loc3_)
                           {
                              §§push(§§pop().§§slot[1]);
                              if(!(_loc2_ && _loc1_))
                              {
                                 §§push(1);
                              }
                           }
                        }
                     }
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = getStyle("tooltipScrollRight");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"scrollRightButton.toolTip");
                  }
                  §§goto(addr99);
               }
            }
            §§push(§§newactivation());
         }
         addr99:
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
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this._385593099dataGroup = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get motionPath() : SimpleMotionPath
      {
         return this._721040133motionPath;
      }
      
      public function set motionPath(param1:SimpleMotionPath) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._721040133motionPath;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._721040133motionPath = param1;
                  if(_loc3_)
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"motionPath",_loc2_,param1));
         addr62:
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
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollAnimation",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollLeftButton() : DynamicImageButton
      {
         return this._75450170scrollLeftButton;
      }
      
      public function set scrollLeftButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._75450170scrollLeftButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollLeftButton",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._75450170scrollLeftButton = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollRightButton() : DynamicImageButton
      {
         return this._1993162593scrollRightButton;
      }
      
      public function set scrollRightButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1993162593scrollRightButton;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1993162593scrollRightButton = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollRightButton",_loc2_,param1));
         addr68:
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
   }
}

