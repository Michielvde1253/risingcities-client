package net.bigpoint.cityrama.view.departmentBook.ui.components
{
   import com.greensock.TweenMax;
   import flash.accessibility.*;
   import flash.debugger.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.filters.GlowFilter;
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
   import mx.controls.ToolTip;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.departmentBook.vo.DepartmentThresholdBarVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   
   use namespace mx_internal;
   
   public class SecurityBarPartComponent extends Group implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _756762963bubbleGroup:Group;
      
      private var _74026253maskGroup:Group;
      
      private var _169633629maskPreviewGroup:Group;
      
      private var _1318318899staticBG:HGroup;
      
      private var _146540369staticBarMask:HGroup;
      
      private var _1276435141staticPreviewBarMask:HGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _dataIsDirty:Boolean = false;
      
      private var _progressIsDirty:Boolean = false;
      
      private var _data:DepartmentThresholdBarVo;
      
      private var _currentThreshold:int;
      
      private var _bubbleTip:ToolTip;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function SecurityBarPartComponent()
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
            if(_loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               if(!_loc4_)
               {
                  addr118:
                  §§push(§§newactivation());
                  if(!_loc4_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[3] = this;
                  if(_loc3_ || _loc3_)
                  {
                     if(_watcherSetupUtil == null)
                     {
                        if(_loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc3_ || _loc2_)
                           {
                           }
                           addr270:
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
                                          if(!(_loc3_ || _loc3_))
                                          {
                                             break;
                                          }
                                          §§push(§§newactivation());
                                          if(!(_loc3_ || _loc2_))
                                          {
                                             continue loop1;
                                          }
                                          §§push(§§pop().§§slot[4]);
                                          if(!_loc4_)
                                          {
                                             §§push(uint(§§pop() + 1));
                                             if(!_loc3_)
                                             {
                                                continue loop2;
                                             }
                                          }
                                          §§push(§§newactivation());
                                          if(!_loc3_)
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
                        addr225:
                        this.percentWidth = 100;
                        if(_loc3_ || _loc3_)
                        {
                           this.percentHeight = 100;
                           if(_loc3_)
                           {
                           }
                           addr269:
                           §§goto(addr270);
                           §§push(§§newactivation());
                        }
                        this.mxmlContent = [this._SecurityBarPartComponent_HGroup1_i(),this._SecurityBarPartComponent_HGroup2_i(),this._SecurityBarPartComponent_Group2_i(),this._SecurityBarPartComponent_HGroup4_i(),this._SecurityBarPartComponent_Group3_i(),this._SecurityBarPartComponent_Group4_i()];
                        if(_loc4_)
                        {
                        }
                        §§goto(addr269);
                     }
                     addr175:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return SecurityBarPartComponent[param1];
                     },bindings,watchers);
                     if(_loc3_ || _loc3_)
                     {
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(_loc3_)
                        {
                           addr208:
                           mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                           if(_loc3_)
                           {
                              §§goto(addr225);
                           }
                        }
                     }
                  }
               }
               addr257:
               this.addEventListener("creationComplete",this.___SecurityBarPartComponent_Group1_creationComplete);
               if(!(_loc4_ && Boolean(this)))
               {
                  §§goto(addr269);
               }
               §§goto(addr270);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(!_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(!_loc4_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!_loc4_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc3_ || _loc2_)
                        {
                           super();
                           if(_loc3_ || _loc1_)
                           {
                           }
                        }
                        mx_internal::_document = this;
                        if(!_loc4_)
                        {
                           §§push(§§newactivation());
                           if(!(_loc4_ && _loc2_))
                           {
                              §§pop().§§slot[1] = this._SecurityBarPartComponent_bindingsSetup();
                              if(_loc4_ && Boolean(this))
                              {
                              }
                              §§goto(addr208);
                           }
                           §§goto(addr118);
                        }
                     }
                     §§push(§§newactivation());
                     if(_loc3_ || _loc2_)
                     {
                        §§pop().§§slot[2] = [];
                        if(!_loc4_)
                        {
                           §§push(§§newactivation());
                           if(_loc3_)
                           {
                              §§goto(addr118);
                           }
                        }
                        §§goto(addr257);
                     }
                     §§goto(addr270);
                  }
               }
               §§goto(addr270);
            }
            §§goto(addr269);
         }
         §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_departmentBook_ui_components_SecurityBarPartComponentWatcherSetupUtil");
         if(!_loc4_)
         {
            §§push(§§newactivation());
            if(_loc3_ || Boolean(this))
            {
               §§pop().§§slot[5]["init"](null);
               if(_loc3_)
               {
               }
            }
            §§goto(addr270);
         }
         §§goto(addr175);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || SecurityBarPartComponent)
         {
            SecurityBarPartComponent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr43);
            }
            this.__moduleFactoryInitialized = true;
            addr43:
            return;
         }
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
      
      public function set data(param1:DepartmentThresholdBarVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_)
               {
                  this._data = param1;
                  if(_loc2_ && Boolean(param1))
                  {
                  }
               }
               this._dataIsDirty = true;
               if(_loc3_ || _loc2_)
               {
                  invalidateProperties();
                  if(_loc3_)
                  {
                  }
               }
            }
            else
            {
               this.updatePercent(param1.percent);
            }
         }
      }
      
      public function updatePercent(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data.percent))
            {
               if(_loc2_ || _loc3_)
               {
                  this._data.currentValue = param1;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr66);
         }
         this._progressIsDirty = true;
         if(_loc2_ || _loc3_)
         {
            invalidateProperties();
         }
         addr66:
      }
      
      public function get currentThreshold() : int
      {
         return this._currentThreshold;
      }
      
      private function handleCreationComplete(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.maskGroup.mask = this.staticBarMask;
            if(_loc3_)
            {
            }
            §§goto(addr43);
         }
         this.maskPreviewGroup.mask = this.staticPreviewBarMask;
         if(_loc2_)
         {
            invalidateProperties();
         }
         addr43:
      }
      
      override protected function commitProperties() : void
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc1_:* = 0;
         var _loc3_:BriskImageDynaLib = null;
         var _loc4_:* = NaN;
         var _loc5_:* = NaN;
         var _loc6_:* = NaN;
         var _loc7_:* = 0;
         if(!_loc10_)
         {
            super.commitProperties();
         }
         var _loc2_:* = false;
         if(!(_loc10_ && Boolean(_loc3_)))
         {
            if(this.staticBG.width == 0)
            {
               if(_loc11_)
               {
                  return;
               }
               addr171:
               §§push(this._data.showPreview);
            }
            else
            {
               §§push(this._progressIsDirty);
               if(!(_loc10_ && _loc2_))
               {
                  §§push(§§pop());
                  if(_loc11_)
                  {
                     if(!§§pop())
                     {
                        if(!_loc10_)
                        {
                           §§pop();
                           if(!_loc10_)
                           {
                              §§push(this._dataIsDirty);
                              if(_loc10_)
                              {
                              }
                           }
                           addr112:
                           §§push(Math.floor(4 + this.staticBarMask.width * -1 * (1 - Math.min(Number(this._data.percent),1))));
                           if(_loc11_)
                           {
                              addr135:
                              _loc5_ = §§pop();
                              if(!(_loc10_ && Boolean(this)))
                              {
                                 TweenMax.fromTo(this.maskGroup,0.8,{"left":_loc4_},{"left":_loc5_});
                                 if(_loc11_)
                                 {
                                 }
                                 §§goto(addr171);
                              }
                              this.maskGroup.visible = this._data.percent > 0;
                              if(_loc11_ || _loc2_)
                              {
                                 §§goto(addr171);
                              }
                              addr229:
                              for each(_loc3_ in this.bubbleGroup)
                              {
                                 if(!(_loc10_ && Boolean(_loc3_)))
                                 {
                                    if(!_loc3_)
                                    {
                                       continue;
                                    }
                                    if(_loc11_ || Boolean(_loc3_))
                                    {
                                    }
                                    addr274:
                                    §§push(_loc3_);
                                    if(_loc11_)
                                    {
                                       addr289:
                                       if(!_loc2_)
                                       {
                                          §§push("bubble_unchecked");
                                       }
                                       §§pop().dynaBmpSourceName = §§pop();
                                       if(_loc10_ && Boolean(_loc3_))
                                       {
                                          continue;
                                       }
                                       addr304:
                                       §§push(_loc3_);
                                       if(_loc11_)
                                       {
                                          addr322:
                                          if(!_loc2_)
                                          {
                                             §§push(this._data);
                                          }
                                          §§push(§§pop().openBubbleTooltip);
                                          if(!(_loc10_ && Boolean(this)))
                                          {
                                             addr330:
                                             §§push(§§pop());
                                          }
                                          §§pop().toolTip = §§pop();
                                          continue;
                                       }
                                       §§push(this._data);
                                       if(_loc11_)
                                       {
                                          §§push(§§pop().reachedBubbleTooltip);
                                          if(!_loc10_)
                                          {
                                             §§push(§§pop());
                                             if(_loc10_)
                                             {
                                             }
                                          }
                                          §§goto(addr330);
                                       }
                                       else
                                       {
                                          §§goto(addr322);
                                       }
                                    }
                                    §§push("bubble_checked");
                                    if(_loc10_ && Boolean(this))
                                    {
                                    }
                                    §§goto(addr289);
                                 }
                                 _loc1_ = Number(_loc3_.id);
                                 if(!_loc10_)
                                 {
                                    _loc2_ = this._data.currentValue >= _loc1_;
                                    if(_loc11_)
                                    {
                                       §§goto(addr274);
                                    }
                                 }
                                 §§goto(addr304);
                              }
                              if(_loc11_ || Boolean(_loc1_))
                              {
                                 addr343:
                                 §§push(this._dataIsDirty);
                                 if(!(_loc10_ && Boolean(this)))
                                 {
                                    if(§§pop())
                                    {
                                       if(!(_loc10_ && Boolean(_loc1_)))
                                       {
                                          this._dataIsDirty = false;
                                          if(!_loc10_)
                                          {
                                             this.bubbleGroup.removeAllElements();
                                             if(_loc11_ || Boolean(_loc3_))
                                             {
                                             }
                                          }
                                          §§push(this._data);
                                          if(!_loc10_)
                                          {
                                             §§push(§§pop().showBubbles);
                                             if(!_loc10_)
                                             {
                                                if(§§pop())
                                                {
                                                   if(_loc11_)
                                                   {
                                                      §§push(0);
                                                      if(_loc11_ || Boolean(_loc3_))
                                                      {
                                                         _loc7_ = §§pop();
                                                         addr435:
                                                         if(_loc11_)
                                                         {
                                                            addr600:
                                                            while(true)
                                                            {
                                                               §§push(_loc7_);
                                                               addr601:
                                                               while(§§pop() < this._data.thresholds.length)
                                                               {
                                                                  §§push(this._data);
                                                                  if(_loc11_)
                                                                  {
                                                                  }
                                                                  while(true)
                                                                  {
                                                                     §§push(§§pop().currentValue >= _loc1_);
                                                                  }
                                                               }
                                                            }
                                                            addr600:
                                                         }
                                                         while(true)
                                                         {
                                                            _loc3_ = new BriskImageDynaLib();
                                                            if(_loc11_)
                                                            {
                                                               _loc3_.id = _loc1_.toString();
                                                               if(_loc11_)
                                                               {
                                                                  _loc3_.dynaLibName = "gui_popups_emergencyBook";
                                                                  if(_loc11_)
                                                                  {
                                                                  }
                                                                  §§goto(addr600);
                                                               }
                                                               §§push(_loc3_);
                                                               if(!_loc10_)
                                                               {
                                                                  addr462:
                                                                  if(!_loc2_)
                                                                  {
                                                                     §§push("bubble_unchecked");
                                                                  }
                                                                  §§pop().dynaBmpSourceName = §§pop();
                                                                  if(!_loc10_)
                                                                  {
                                                                     _loc3_.addEventListener(MouseEvent.ROLL_OVER,this.handleRollOverBubble);
                                                                     if(_loc11_)
                                                                     {
                                                                     }
                                                                     addr519:
                                                                     §§push(_loc3_);
                                                                     §§push(this.height / 2);
                                                                     if(!(_loc10_ && Boolean(_loc1_)))
                                                                     {
                                                                        §§push(§§pop() - 12);
                                                                     }
                                                                     §§pop().top = §§pop();
                                                                     if(!(_loc10_ && _loc2_))
                                                                     {
                                                                        addr541:
                                                                        §§push(_loc3_);
                                                                        if(_loc11_ || Boolean(_loc3_))
                                                                        {
                                                                           addr569:
                                                                           if(!_loc2_)
                                                                           {
                                                                              §§push(this._data);
                                                                           }
                                                                           §§push(§§pop().openBubbleTooltip);
                                                                           if(_loc11_)
                                                                           {
                                                                              addr572:
                                                                              §§push(§§pop());
                                                                           }
                                                                           §§pop().toolTip = §§pop();
                                                                           if(!(_loc10_ && Boolean(this)))
                                                                           {
                                                                              addr588:
                                                                              this.bubbleGroup.addElement(_loc3_);
                                                                              if(_loc11_ || _loc2_)
                                                                              {
                                                                                 _loc7_++;
                                                                              }
                                                                           }
                                                                        }
                                                                        §§push(this._data);
                                                                        if(!_loc10_)
                                                                        {
                                                                           §§push(§§pop().reachedBubbleTooltip);
                                                                           if(!_loc10_)
                                                                           {
                                                                              §§push(§§pop());
                                                                              if(_loc10_ && Boolean(_loc1_))
                                                                              {
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              §§goto(addr572);
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           §§goto(addr569);
                                                                        }
                                                                        §§goto(addr569);
                                                                     }
                                                                     §§goto(addr600);
                                                                  }
                                                                  _loc3_.addEventListener(MouseEvent.ROLL_OUT,this.handleRollOutBubble);
                                                                  if(_loc11_ || Boolean(this))
                                                                  {
                                                                  }
                                                                  §§goto(addr588);
                                                               }
                                                               §§push("bubble_checked");
                                                               if(_loc11_)
                                                               {
                                                               }
                                                               §§goto(addr462);
                                                            }
                                                            §§push(_loc3_);
                                                            §§push(this.staticBG.width - 8);
                                                            if(_loc11_)
                                                            {
                                                               §§push(_loc1_);
                                                               if(_loc11_ || Boolean(_loc3_))
                                                               {
                                                                  §§push(§§pop() * (§§pop() / this._data.maxRange));
                                                                  if(_loc11_)
                                                                  {
                                                                  }
                                                                  addr511:
                                                                  §§pop().left = §§pop();
                                                                  if(!(_loc10_ && Boolean(_loc3_)))
                                                                  {
                                                                     §§goto(addr519);
                                                                  }
                                                                  §§goto(addr541);
                                                               }
                                                               addr510:
                                                               §§goto(addr511);
                                                               §§push(§§pop() - §§pop());
                                                            }
                                                            §§goto(addr510);
                                                         }
                                                         addr435:
                                                      }
                                                      while(true)
                                                      {
                                                         _loc1_ = §§pop();
                                                         if(_loc10_ && _loc2_)
                                                         {
                                                         }
                                                         §§goto(addr435);
                                                      }
                                                      addr414:
                                                   }
                                                }
                                             }
                                          }
                                          while(true)
                                          {
                                             §§push(int(§§pop().thresholds[_loc7_].threshold));
                                             if(!(_loc10_ && _loc2_))
                                             {
                                                §§goto(addr414);
                                             }
                                             §§goto(addr601);
                                          }
                                       }
                                    }
                                    §§goto(addr606);
                                 }
                                 while(true)
                                 {
                                    _loc2_ = §§pop();
                                    if(_loc11_ || _loc2_)
                                    {
                                       §§goto(addr435);
                                    }
                                    addr606:
                                    return;
                                 }
                              }
                              while(true)
                              {
                                 §§goto(addr424);
                              }
                           }
                           addr198:
                           _loc6_ = §§pop();
                           if(!_loc10_)
                           {
                              TweenMax.fromTo(this.maskPreviewGroup,0.8,{"left":_loc4_},{
                                 "delay":1,
                                 "left":_loc6_
                              });
                              if(_loc10_ && Boolean(this))
                              {
                              }
                              §§goto(addr229);
                           }
                           this.maskPreviewGroup.visible = this._data.previewPercent > 0;
                           §§goto(addr229);
                        }
                     }
                  }
                  addr76:
                  if(§§pop())
                  {
                     if(_loc11_ || _loc2_)
                     {
                        this._progressIsDirty = false;
                        if(_loc11_)
                        {
                        }
                        addr177:
                        §§goto(addr198);
                        §§push(Math.floor(4 + this.staticPreviewBarMask.width * -1 * (1 - Math.min(Number(this._data.previewPercent),1))));
                     }
                     §§goto(addr171);
                  }
                  §§goto(addr343);
               }
               §§push(§§pop());
               if(_loc11_)
               {
                  §§goto(addr76);
               }
            }
            if(§§pop())
            {
               if(_loc11_)
               {
                  §§goto(addr177);
               }
               §§goto(addr198);
            }
            §§goto(addr229);
         }
         §§push(Math.floor(this.staticPreviewBarMask.width * -1));
         if(_loc11_ || _loc2_)
         {
            _loc4_ = §§pop();
            if(_loc11_ || Boolean(this))
            {
               §§goto(addr112);
            }
            §§goto(addr171);
         }
         §§goto(addr135);
      }
      
      private function handleRollOutBubble(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            dispatchEvent(new Event("RollOutBarComponent"));
            if(_loc3_)
            {
            }
            §§goto(addr39);
         }
         param1.target.filters = [];
         addr39:
      }
      
      private function handleRollOverBubble(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this._currentThreshold = Number(param1.target.id);
            if(!_loc3_)
            {
               param1.target.filters = [new GlowFilter(201326591,1,4,4,2,1)];
               if(_loc2_)
               {
               }
               §§goto(addr62);
            }
         }
         dispatchEvent(new Event("RollOverBarComponent"));
         addr62:
      }
      
      private function _SecurityBarPartComponent_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.verticalCenter = 0;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.percentWidth = 100;
               if(!_loc2_)
               {
                  _loc1_.gap = 0;
                  if(_loc2_)
                  {
                  }
               }
               addr58:
               _loc1_.id = "staticBG";
               if(_loc3_)
               {
                  addr63:
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                        §§goto(addr96);
                     }
                  }
               }
               §§goto(addr90);
            }
            this.staticBG = _loc1_;
            if(!_loc2_)
            {
               addr90:
               BindingManager.executeBindings(this,"staticBG",this.staticBG);
               §§goto(addr96);
            }
            addr96:
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._SecurityBarPartComponent_BriskImageDynaLib1_c(),this._SecurityBarPartComponent_BriskImageDynaLib2_c(),this._SecurityBarPartComponent_BriskImageDynaLib3_c()];
         if(!_loc2_)
         {
            §§goto(addr58);
         }
         §§goto(addr63);
      }
      
      private function _SecurityBarPartComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "infrabar_bg_left";
               if(_loc2_)
               {
               }
               §§goto(addr62);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr62:
         return _loc1_;
      }
      
      private function _SecurityBarPartComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "infrabar_bg_middle";
               if(_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _SecurityBarPartComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "infrabar_bg_right";
               if(_loc2_)
               {
               }
               §§goto(addr61);
            }
            §§goto(addr58);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr58:
               _loc1_.document = this;
               §§goto(addr61);
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _SecurityBarPartComponent_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.verticalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.gap = 0;
               if(!_loc3_)
               {
                  _loc1_.left = 4;
                  if(!_loc3_)
                  {
                     _loc1_.right = 4;
                     if(!(_loc3_ && _loc2_))
                     {
                        _loc1_.mxmlContent = [this._SecurityBarPartComponent_BriskImageDynaLib4_c(),this._SecurityBarPartComponent_BriskImageDynaLib5_c(),this._SecurityBarPartComponent_BriskImageDynaLib6_c()];
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                     addr72:
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && Boolean(this)))
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                           §§goto(addr110);
                        }
                     }
                  }
                  §§goto(addr104);
               }
               _loc1_.id = "staticPreviewBarMask";
               if(_loc2_)
               {
                  §§goto(addr72);
               }
               §§goto(addr104);
            }
         }
         this.staticPreviewBarMask = _loc1_;
         if(_loc2_ || Boolean(this))
         {
            addr104:
            BindingManager.executeBindings(this,"staticPreviewBarMask",this.staticPreviewBarMask);
            §§goto(addr110);
         }
         addr110:
         return _loc1_;
      }
      
      private function _SecurityBarPartComponent_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr58);
         }
         _loc1_.dynaBmpSourceName = "infrabar_yellow_left";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr58);
               }
            }
         }
         addr58:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SecurityBarPartComponent_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_)
            {
            }
            §§goto(addr42);
         }
         _loc1_.dynaBmpSourceName = "infrabar_yellow_middle";
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr42);
         }
         addr42:
         _loc1_.percentWidth = 100;
         if(!_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _SecurityBarPartComponent_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infrabar_yellow_right";
               if(_loc2_ || _loc2_)
               {
               }
            }
            §§goto(addr63);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr63);
            }
         }
         addr63:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SecurityBarPartComponent_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.mxmlContent = [this._SecurityBarPartComponent_HGroup3_c()];
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.id = "maskPreviewGroup";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     addr76:
                     this.maskPreviewGroup = _loc1_;
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
                  addr86:
                  BindingManager.executeBindings(this,"maskPreviewGroup",this.maskPreviewGroup);
               }
            }
            _loc1_.document = this;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr76);
            }
            §§goto(addr86);
         }
         return _loc1_;
      }
      
      private function _SecurityBarPartComponent_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.gap = 0;
            if(_loc3_ || _loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.percentWidth = 100;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.mxmlContent = [this._SecurityBarPartComponent_BriskImageDynaLib7_c(),this._SecurityBarPartComponent_BriskImageDynaLib8_c(),this._SecurityBarPartComponent_BriskImageDynaLib9_c()];
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            §§goto(addr98);
         }
         _loc1_.document = this;
         addr98:
         return _loc1_;
      }
      
      private function _SecurityBarPartComponent_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infrabar_yellow_left";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr44);
            }
         }
         _loc1_.document = this;
         addr44:
         return _loc1_;
      }
      
      private function _SecurityBarPartComponent_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infrabar_yellow_middle";
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr69);
         }
         _loc1_.percentWidth = 100;
         if(!_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr69);
            }
         }
         addr69:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SecurityBarPartComponent_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_)
            {
            }
            addr58:
            _loc1_.document = this;
            §§goto(addr61);
         }
         _loc1_.dynaBmpSourceName = "infrabar_yellow_right";
         if(!(_loc3_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr61:
            return _loc1_;
         }
         §§goto(addr58);
      }
      
      private function _SecurityBarPartComponent_HGroup4_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.verticalCenter = 0;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.gap = 0;
               if(_loc2_)
               {
               }
               addr94:
               _loc1_.document = this;
               if(!_loc3_)
               {
                  addr99:
                  this.staticBarMask = _loc1_;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     addr109:
                     BindingManager.executeBindings(this,"staticBarMask",this.staticBarMask);
                  }
               }
               §§goto(addr115);
            }
            _loc1_.left = 4;
            if(_loc2_)
            {
               _loc1_.right = 4;
               if(_loc3_ && Boolean(this))
               {
               }
               addr115:
               return _loc1_;
            }
            _loc1_.mxmlContent = [this._SecurityBarPartComponent_BriskImageDynaLib10_c(),this._SecurityBarPartComponent_BriskImageDynaLib11_c(),this._SecurityBarPartComponent_BriskImageDynaLib12_c()];
            if(_loc3_)
            {
            }
            §§goto(addr109);
         }
         _loc1_.id = "staticBarMask";
         if(!(_loc3_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr109);
            }
            §§goto(addr99);
         }
         §§goto(addr94);
      }
      
      private function _SecurityBarPartComponent_BriskImageDynaLib10_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "infrabar_green_left";
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr66);
            }
            §§goto(addr63);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr63:
               _loc1_.document = this;
               §§goto(addr66);
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _SecurityBarPartComponent_BriskImageDynaLib11_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr53);
         }
         _loc1_.dynaBmpSourceName = "infrabar_green_middle";
         if(_loc2_ || Boolean(this))
         {
            addr53:
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
               §§goto(addr71);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr68:
                  _loc1_.document = this;
               }
            }
            addr71:
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _SecurityBarPartComponent_BriskImageDynaLib12_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infrabar_green_right";
               if(_loc2_ && Boolean(this))
               {
               }
               addr59:
               _loc1_.document = this;
            }
            §§goto(addr62);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               §§goto(addr59);
            }
         }
         addr62:
         return _loc1_;
      }
      
      private function _SecurityBarPartComponent_Group3_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.percentHeight = 100;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._SecurityBarPartComponent_HGroup5_c()];
               if(_loc2_)
               {
               }
               §§goto(addr92);
            }
            addr86:
            BindingManager.executeBindings(this,"maskGroup",this.maskGroup);
            §§goto(addr92);
         }
         _loc1_.id = "maskGroup";
         if(_loc3_ || Boolean(this))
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
               §§goto(addr92);
            }
            this.maskGroup = _loc1_;
            if(_loc3_ || _loc3_)
            {
            }
            addr92:
            return _loc1_;
         }
         §§goto(addr86);
      }
      
      private function _SecurityBarPartComponent_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.gap = 0;
            if(_loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.mxmlContent = [this._SecurityBarPartComponent_BriskImageDynaLib13_c(),this._SecurityBarPartComponent_BriskImageDynaLib14_c(),this._SecurityBarPartComponent_BriskImageDynaLib15_c()];
                     if(_loc3_)
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr83);
            }
         }
         _loc1_.document = this;
         addr83:
         return _loc1_;
      }
      
      private function _SecurityBarPartComponent_BriskImageDynaLib13_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "infrabar_green_left";
               if(!(_loc2_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  §§goto(addr67);
               }
            }
         }
         _loc1_.document = this;
         addr67:
         return _loc1_;
      }
      
      private function _SecurityBarPartComponent_BriskImageDynaLib14_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "infrabar_green_middle";
               if(_loc3_)
               {
               }
               §§goto(addr79);
            }
         }
         _loc1_.percentWidth = 100;
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr79);
            }
         }
         addr79:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SecurityBarPartComponent_BriskImageDynaLib15_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "infrabar_green_right";
               if(_loc3_)
               {
               }
               §§goto(addr44);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr44:
         return _loc1_;
      }
      
      private function _SecurityBarPartComponent_Group4_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.includeInLayout = false;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.id = "bubbleGroup";
                  if(!(_loc2_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr84);
         }
         this.bubbleGroup = _loc1_;
         if(_loc3_)
         {
            §§goto(addr84);
         }
         addr84:
         BindingManager.executeBindings(this,"bubbleGroup",this.bubbleGroup);
         return _loc1_;
      }
      
      public function ___SecurityBarPartComponent_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleCreationComplete();
         }
      }
      
      private function _SecurityBarPartComponent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!_loc2_)
         {
            §§pop().§§slot[1] = [];
            if(!_loc2_)
            {
               §§push(§§newactivation());
               if(_loc3_ || _loc2_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_ || _loc1_)
                  {
                     addr108:
                     §§push(0);
                     if(_loc3_ || _loc3_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():Number
                        {
                           return staticPreviewBarMask.width;
                        },null,"maskPreviewGroup.width");
                        if(!_loc2_)
                        {
                           addr127:
                           §§push(§§newactivation());
                           if(_loc3_ || _loc3_)
                           {
                              §§push(§§pop().§§slot[1]);
                              if(_loc3_)
                              {
                                 §§push(1);
                                 if(_loc3_)
                                 {
                                    §§pop()[§§pop()] = new Binding(this,function():Object
                                    {
                                       return staticPreviewBarMask.width * -1;
                                    },null,"maskPreviewGroup.left");
                                    if(_loc3_)
                                    {
                                       §§push(§§newactivation());
                                       if(_loc2_)
                                       {
                                       }
                                    }
                                 }
                                 addr131:
                                 §§pop()[§§pop()] = new Binding(this,function():Object
                                 {
                                    return staticBarMask.width * -1;
                                 },null,"maskGroup.left");
                                 §§push(result);
                              }
                           }
                           §§push(§§pop().§§slot[1]);
                           if(_loc3_)
                           {
                              §§goto(addr131);
                              §§push(3);
                           }
                        }
                     }
                     §§pop()[§§pop()] = new Binding(this,function():Number
                     {
                        return staticBarMask.width;
                     },null,"maskGroup.width");
                     if(_loc2_)
                     {
                     }
                     §§goto(addr131);
                  }
                  §§goto(addr140);
               }
            }
            §§push(§§newactivation());
            if(_loc3_)
            {
               §§goto(addr127);
            }
            §§goto(addr131);
         }
         §§push(§§pop().§§slot[1]);
         if(!(_loc2_ && _loc1_))
         {
            §§push(2);
            if(_loc3_ || _loc1_)
            {
               §§goto(addr108);
            }
            §§goto(addr131);
         }
         addr140:
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get bubbleGroup() : Group
      {
         return this._756762963bubbleGroup;
      }
      
      public function set bubbleGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._756762963bubbleGroup;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr78);
         }
         this._756762963bubbleGroup = param1;
         if(_loc4_ || Boolean(param1))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr78);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bubbleGroup",_loc2_,param1));
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get maskGroup() : Group
      {
         return this._74026253maskGroup;
      }
      
      public function set maskGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._74026253maskGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._74026253maskGroup = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"maskGroup",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get maskPreviewGroup() : Group
      {
         return this._169633629maskPreviewGroup;
      }
      
      public function set maskPreviewGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._169633629maskPreviewGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._169633629maskPreviewGroup = param1;
                  if(!(_loc4_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"maskPreviewGroup",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get staticBG() : HGroup
      {
         return this._1318318899staticBG;
      }
      
      public function set staticBG(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1318318899staticBG;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1318318899staticBG = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"staticBG",_loc2_,param1));
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get staticBarMask() : HGroup
      {
         return this._146540369staticBarMask;
      }
      
      public function set staticBarMask(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._146540369staticBarMask;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._146540369staticBarMask = param1;
                  if(_loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"staticBarMask",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get staticPreviewBarMask() : HGroup
      {
         return this._1276435141staticPreviewBarMask;
      }
      
      public function set staticPreviewBarMask(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1276435141staticPreviewBarMask;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._1276435141staticPreviewBarMask = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"staticPreviewBarMask",_loc2_,param1));
               }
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
   }
}

