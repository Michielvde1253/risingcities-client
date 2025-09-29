package net.bigpoint.cityrama.view.architectBook.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintImageValueVO;
   import net.bigpoint.cityrama.model.detailViews.MainLayerProxy;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.LocaUtils;
   import spark.components.HGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class ArchitectImageValueItemRenderer extends ItemRenderer implements IStateClient2
   {
      private var _2008488570ImageContainer:HGroup;
      
      private var _1055687225textLabel:LocaLabel;
      
      private var _816216256visual:BriskImageDynaLib;
      
      private var _1595195676visualOK:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function ArchitectImageValueItemRenderer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
            if(_loc2_ || _loc1_)
            {
            }
            addr61:
            this.percentWidth = 100;
            if(_loc2_ || _loc1_)
            {
               addr71:
               this.mxmlContent = [this._ArchitectImageValueItemRenderer_HGroup1_i()];
               if(_loc1_)
               {
               }
               states = [new State({
                  "name":"normal",
                  "overrides":[]
               }),new State({
                  "name":"hovered",
                  "overrides":[]
               }),new State({
                  "name":"selected",
                  "overrides":[]
               })];
               addr114:
               return;
               addr83:
            }
            this.currentState = "normal";
            if(_loc2_)
            {
               §§goto(addr83);
            }
            §§goto(addr114);
         }
         mx_internal::_document = this;
         if(_loc2_ || _loc1_)
         {
            this.autoDrawBackground = false;
            if(_loc1_ && _loc1_)
            {
            }
            §§goto(addr61);
         }
         §§goto(addr71);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr61);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
         addr61:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:BlueprintImageValueVO = null;
         if(!(_loc5_ && Boolean(param1)))
         {
            super.data = param1;
            if(_loc4_ || _loc3_)
            {
            }
            addr35:
            _loc2_ = param1 as BlueprintImageValueVO;
            if(_loc4_ || Boolean(this))
            {
               §§push(_loc2_.visualName);
               if(_loc4_)
               {
                  §§push("");
                  if(!_loc5_)
                  {
                     if(§§pop() == §§pop())
                     {
                        if(_loc4_)
                        {
                           addr156:
                           §§push(this.visual);
                           if(!(_loc5_ && Boolean(this)))
                           {
                              §§push(this.visual);
                              if(!(_loc5_ && Boolean(this)))
                              {
                                 §§push(false);
                                 if(_loc4_ || Boolean(_loc2_))
                                 {
                                    addr159:
                                    §§push(§§pop());
                                    if(!(_loc5_ && _loc3_))
                                    {
                                       var _loc3_:* = §§pop();
                                       if(!(_loc5_ && Boolean(this)))
                                       {
                                          §§pop().includeInLayout = §§pop();
                                          if(!(_loc5_ && Boolean(param1)))
                                          {
                                             addr162:
                                             §§push(_loc3_);
                                             if(!_loc5_)
                                             {
                                                addr250:
                                                if(_loc4_ || Boolean(param1))
                                                {
                                                   §§pop().visible = §§pop();
                                                   if(!_loc5_)
                                                   {
                                                      addr165:
                                                      §§push(_loc2_.textLabel);
                                                      if(!_loc5_)
                                                      {
                                                         §§push("");
                                                         if(_loc4_)
                                                         {
                                                            if(§§pop() == §§pop())
                                                            {
                                                               if(!(_loc5_ && Boolean(this)))
                                                               {
                                                                  §§push(this.textLabel);
                                                                  if(_loc4_)
                                                                  {
                                                                     §§push(false);
                                                                     if(!(_loc5_ && Boolean(param1)))
                                                                     {
                                                                        §§pop().visible = §§pop();
                                                                        if(_loc4_ || Boolean(_loc2_))
                                                                        {
                                                                        }
                                                                        addr331:
                                                                        §§push(this.visualOK);
                                                                        if(!_loc5_)
                                                                        {
                                                                           §§push(true);
                                                                           if(!(_loc5_ && _loc3_))
                                                                           {
                                                                              §§pop().visible = §§pop();
                                                                              if(_loc4_)
                                                                              {
                                                                                 addr418:
                                                                                 addr417:
                                                                                 addr415:
                                                                                 addr416:
                                                                                 addr346:
                                                                                 §§push(this.visualOK);
                                                                                 if(!_loc4_)
                                                                                 {
                                                                                    addr413:
                                                                                    §§push(this.visualOK);
                                                                                 }
                                                                                 §§pop().includeInLayout = _loc3_ = false;
                                                                                 addr421:
                                                                                 §§pop().visible = _loc3_;
                                                                                 addr420:
                                                                                 addr419:
                                                                                 if(_loc5_)
                                                                                 {
                                                                                 }
                                                                                 addr486:
                                                                                 return;
                                                                                 addr467:
                                                                              }
                                                                              this.toolTip = LocaUtils.getString("rcl.tooltips.residentialBook","rcl.tooltips.residentialBook.effects.mood");
                                                                              addr452:
                                                                              if(_loc4_)
                                                                              {
                                                                                 §§goto(addr467);
                                                                              }
                                                                              §§goto(addr486);
                                                                           }
                                                                           else
                                                                           {
                                                                              addr408:
                                                                              §§pop().visible = §§pop();
                                                                              if(_loc4_)
                                                                              {
                                                                                 addr411:
                                                                                 §§goto(addr413);
                                                                                 §§push(this.visualOK);
                                                                              }
                                                                           }
                                                                        }
                                                                        §§push(this.visualOK);
                                                                        if(_loc4_)
                                                                        {
                                                                           §§push(true);
                                                                           if(_loc4_)
                                                                           {
                                                                              §§push(§§pop());
                                                                              if(_loc4_ || Boolean(this))
                                                                              {
                                                                                 _loc3_ = §§pop();
                                                                                 if(!_loc5_)
                                                                                 {
                                                                                    §§pop().includeInLayout = §§pop();
                                                                                    if(!_loc5_)
                                                                                    {
                                                                                       §§push(_loc3_);
                                                                                       if(_loc4_ || Boolean(_loc2_))
                                                                                       {
                                                                                          if(_loc4_ || Boolean(_loc2_))
                                                                                          {
                                                                                             §§pop().visible = §§pop();
                                                                                             if(_loc4_)
                                                                                             {
                                                                                             }
                                                                                             addr480:
                                                                                             this.toolTip = LocaUtils.getString("rcl.tooltips.residentialBook","rcl.tooltips.residentialBook.effects.energy");
                                                                                          }
                                                                                          §§goto(addr486);
                                                                                       }
                                                                                       §§goto(addr421);
                                                                                    }
                                                                                    §§goto(addr420);
                                                                                 }
                                                                                 §§goto(addr419);
                                                                              }
                                                                              §§goto(addr418);
                                                                           }
                                                                           §§goto(addr417);
                                                                        }
                                                                        else
                                                                        {
                                                                           §§goto(addr415);
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        addr206:
                                                                        §§pop().visible = §§pop();
                                                                        if(!_loc5_)
                                                                        {
                                                                           §§push(this.textLabel);
                                                                           if(_loc5_ && _loc3_)
                                                                           {
                                                                           }
                                                                        }
                                                                        addr223:
                                                                        §§push(_loc2_.valueFontSize);
                                                                        if(_loc4_ || Boolean(this))
                                                                        {
                                                                           §§push(0);
                                                                           if(_loc4_ || _loc3_)
                                                                           {
                                                                              if(§§pop() != §§pop())
                                                                              {
                                                                                 if(_loc5_)
                                                                                 {
                                                                                 }
                                                                                 addr322:
                                                                                 §§push(this.visualOK);
                                                                                 if(!_loc5_)
                                                                                 {
                                                                                    addr328:
                                                                                    §§pop().dynaBmpSourceName = _loc2_.visualOKName;
                                                                                    if(!_loc5_)
                                                                                    {
                                                                                       §§goto(addr331);
                                                                                    }
                                                                                    §§goto(addr418);
                                                                                 }
                                                                                 §§goto(addr413);
                                                                              }
                                                                           }
                                                                           addr272:
                                                                           if(§§pop() != §§pop())
                                                                           {
                                                                              if(_loc5_)
                                                                              {
                                                                              }
                                                                              §§goto(addr331);
                                                                           }
                                                                        }
                                                                        §§goto(addr272);
                                                                        §§push(0);
                                                                     }
                                                                     addr288:
                                                                     §§push(_loc2_.visualOKName);
                                                                     if(!_loc5_)
                                                                     {
                                                                        §§push("");
                                                                     }
                                                                  }
                                                                  §§pop().text = _loc2_.textLabel;
                                                                  if(_loc4_)
                                                                  {
                                                                     §§goto(addr223);
                                                                  }
                                                                  §§goto(addr346);
                                                               }
                                                               addr424:
                                                               §§push(_loc2_.effectType);
                                                               if(_loc4_ || Boolean(this))
                                                               {
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§push(this.textLabel);
                                                               if(_loc4_)
                                                               {
                                                                  §§goto(addr206);
                                                                  §§push(true);
                                                               }
                                                            }
                                                            addr254:
                                                            §§push("fontsize");
                                                            if(!_loc5_)
                                                            {
                                                               §§push(_loc2_.valueFontSize);
                                                               if(_loc4_)
                                                               {
                                                                  §§pop().setStyle(§§pop(),§§pop());
                                                                  if(_loc4_ || Boolean(param1))
                                                                  {
                                                                  }
                                                                  §§goto(addr411);
                                                               }
                                                               addr280:
                                                               §§pop().setStyle(§§pop(),§§pop());
                                                               if(!(_loc5_ && Boolean(this)))
                                                               {
                                                                  §§goto(addr288);
                                                               }
                                                               §§goto(addr331);
                                                            }
                                                            §§goto(addr280);
                                                            §§push(_loc2_.valueColor);
                                                         }
                                                      }
                                                      if(§§pop())
                                                      {
                                                         if(_loc4_)
                                                         {
                                                         }
                                                      }
                                                      §§goto(addr418);
                                                   }
                                                   §§goto(addr206);
                                                   §§push(_loc2_.valueColor);
                                                }
                                                §§push(this.textLabel);
                                                if(_loc5_)
                                                {
                                                }
                                                §§goto(addr254);
                                                §§push("color");
                                             }
                                             §§pop().visible = §§pop();
                                             if(!_loc5_)
                                             {
                                                §§goto(addr165);
                                             }
                                             §§goto(addr250);
                                          }
                                          addr161:
                                          §§goto(addr162);
                                       }
                                       addr160:
                                       §§goto(addr161);
                                       §§push(_loc3_);
                                    }
                                    §§pop().includeInLayout = §§pop();
                                    §§goto(addr160);
                                 }
                                 addr158:
                                 _loc3_ = §§pop();
                                 §§goto(addr159);
                              }
                              addr157:
                              §§goto(addr158);
                              §§push(§§pop());
                           }
                           §§goto(addr157);
                           §§push(true);
                        }
                        §§push(_loc2_.effectType);
                        if(_loc4_)
                        {
                           §§push(MainLayerProxy.MOOD);
                           if(_loc4_ || _loc3_)
                           {
                              if(§§pop() == §§pop())
                              {
                                 if(!_loc5_)
                                 {
                                    §§goto(addr452);
                                 }
                                 else
                                 {
                                    §§goto(addr480);
                                 }
                              }
                              else
                              {
                                 §§push(_loc2_.effectType);
                              }
                              §§goto(addr418);
                           }
                           addr472:
                           if(§§pop() == §§pop())
                           {
                              if(!(_loc5_ && Boolean(param1)))
                              {
                                 §§goto(addr480);
                              }
                           }
                           §§goto(addr418);
                        }
                     }
                     else
                     {
                        §§push(this.visual);
                        if(!(_loc5_ && Boolean(param1)))
                        {
                           §§push(_loc2_.visualLibName);
                           if(_loc4_)
                           {
                              §§pop().dynaLibName = §§pop();
                              if(_loc4_)
                              {
                                 §§push(this.visual);
                                 if(_loc4_)
                                 {
                                    §§push(_loc2_.visualName);
                                 }
                              }
                              §§goto(addr322);
                           }
                           §§pop().dynaBmpSourceName = §§pop();
                           if(!(_loc5_ && Boolean(_loc2_)))
                           {
                              §§push(this.visual);
                           }
                           §§goto(addr418);
                        }
                     }
                     §§goto(addr156);
                     §§push(this.visual);
                  }
                  if(§§pop() != §§pop())
                  {
                     if(_loc4_ || Boolean(param1))
                     {
                        §§push(this.visualOK);
                        if(_loc4_ || Boolean(this))
                        {
                           §§push(_loc2_.visualOKLibName);
                           if(!_loc5_)
                           {
                              §§pop().dynaLibName = §§pop();
                              if(_loc4_ || Boolean(param1))
                              {
                                 §§goto(addr322);
                              }
                              §§goto(addr424);
                           }
                        }
                        §§goto(addr328);
                     }
                     §§goto(addr411);
                  }
                  else
                  {
                     §§push(this.visualOK);
                     if(!(_loc5_ && Boolean(this)))
                     {
                        §§push(false);
                        if(_loc4_ || Boolean(this))
                        {
                           §§goto(addr408);
                        }
                        §§goto(addr418);
                     }
                  }
                  §§goto(addr413);
               }
               §§goto(addr472);
               §§push(MainLayerProxy.ENERGY);
            }
            §§goto(addr250);
            §§push(this.textLabel);
         }
         if(param1)
         {
            §§goto(addr35);
         }
         §§goto(addr418);
      }
      
      private function _ArchitectImageValueItemRenderer_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc2_)
               {
                  _loc1_.paddingBottom = 4;
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               addr95:
               this.ImageContainer = _loc1_;
               if(!_loc2_)
               {
                  BindingManager.executeBindings(this,"ImageContainer",this.ImageContainer);
               }
            }
            _loc1_.width = 220;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._ArchitectImageValueItemRenderer_LocaLabel1_i(),this._ArchitectImageValueItemRenderer_BriskImageDynaLib1_i(),this._ArchitectImageValueItemRenderer_BriskImageDynaLib2_i()];
               if(!_loc2_)
               {
                  _loc1_.id = "ImageContainer";
                  if(_loc3_)
                  {
                  }
               }
               addr90:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  §§goto(addr95);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr90);
               }
            }
            §§goto(addr95);
         }
         return _loc1_;
      }
      
      private function _ArchitectImageValueItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.maxWidth = 200;
            if(_loc3_)
            {
               _loc1_.styleName = "fontABlack";
               if(_loc3_)
               {
                  _loc1_.setStyle("color",5726299);
                  if(_loc3_)
                  {
                     _loc1_.setStyle("textAlign","left");
                     if(!(_loc2_ && _loc3_))
                     {
                        _loc1_.setStyle("fontSize",15);
                        if(!_loc2_)
                        {
                           _loc1_.id = "textLabel";
                           if(_loc3_ || _loc2_)
                           {
                           }
                        }
                        §§goto(addr107);
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr107);
               }
            }
            §§goto(addr97);
         }
         _loc1_.document = this;
         if(_loc3_ || Boolean(_loc1_))
         {
            addr97:
            this.textLabel = _loc1_;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr107);
         }
         addr107:
         BindingManager.executeBindings(this,"textLabel",this.textLabel);
         return _loc1_;
      }
      
      private function _ArchitectImageValueItemRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.visible = false;
            if(!_loc2_)
            {
               _loc1_.dynaLibName = "gui_popups_paperPopup";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.includeInLayout = false;
                  if(!_loc2_)
                  {
                     _loc1_.dynaBmpSourceName = "cc_icon_medium";
                     if(_loc3_)
                     {
                     }
                  }
               }
               _loc1_.id = "visual";
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr84);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr84);
         }
         BindingManager.executeBindings(this,"visual",this.visual);
         addr84:
         this.visual = _loc1_;
         if(_loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _ArchitectImageValueItemRenderer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.visible = false;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.includeInLayout = false;
               if(_loc2_)
               {
                  _loc1_.dynaLibName = "gui_popups_paperPopup";
                  if(_loc2_)
                  {
                     _loc1_.dynaBmpSourceName = "checkmark_green";
                     if(!_loc3_)
                     {
                        _loc1_.id = "visualOK";
                        if(_loc3_)
                        {
                        }
                        addr88:
                        BindingManager.executeBindings(this,"visualOK",this.visualOK);
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr94);
         }
         this.visualOK = _loc1_;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr88);
         }
         addr94:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get ImageContainer() : HGroup
      {
         return this._2008488570ImageContainer;
      }
      
      public function set ImageContainer(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2008488570ImageContainer;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"ImageContainer",_loc2_,param1));
            }
            §§goto(addr73);
         }
         this._2008488570ImageContainer = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            addr73:
            return;
         }
         §§goto(addr65);
      }
      
      [Bindable(event="propertyChange")]
      public function get textLabel() : LocaLabel
      {
         return this._1055687225textLabel;
      }
      
      public function set textLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1055687225textLabel;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         this._1055687225textLabel = param1;
         if(_loc3_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"textLabel",_loc2_,param1));
               }
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get visual() : BriskImageDynaLib
      {
         return this._816216256visual;
      }
      
      public function set visual(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._816216256visual;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"visual",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._816216256visual = param1;
         if(_loc3_)
         {
            §§goto(addr48);
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get visualOK() : BriskImageDynaLib
      {
         return this._1595195676visualOK;
      }
      
      public function set visualOK(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1595195676visualOK;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"visualOK",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._1595195676visualOK = param1;
         if(!_loc3_)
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
   }
}

