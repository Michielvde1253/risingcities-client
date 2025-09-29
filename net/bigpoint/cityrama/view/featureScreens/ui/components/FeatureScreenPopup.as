package net.bigpoint.cityrama.view.featureScreens.ui.components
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
   import mx.collections.ArrayCollection;
   import mx.core.ClassFactory;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.featureScreens.vo.FeatureScreenStepDataVo;
   import net.bigpoint.cityrama.model.featureScreens.vo.FeatureScreenVo;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.featureScreens.ui.skins.FeatureListSkin;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   import spark.layouts.HorizontalLayout;
   
   public class FeatureScreenPopup extends PaperPopupWindow
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc1_))
      {
         _skinParts = {
            "moveArea":false,
            "closeButton":false,
            "controlBarGroup":false,
            "contentGroup":false,
            "backButton":false,
            "tabBar":false,
            "sideMenu":false,
            "titleDisplay":false
         };
      }
      
      private var _377211724featureList:List;
      
      private var _1684755691flavorText:LocaLabel;
      
      private var _1055224494itemListGroup:HGroup;
      
      private var _1246295935listGroup:HGroup;
      
      private var _865758629pageLabel:LocaLabel;
      
      private var _66047092scrollLeft:DynamicImageButton;
      
      private var _2053120847scrollRight:DynamicImageButton;
      
      private var _226305183scrollerLeft:Group;
      
      private var _1580134914scrollerRight:Group;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _featureData:FeatureScreenVo;
      
      private var _page:int = 1;
      
      private var _maxPage:int;
      
      private var _isDirty:Boolean;
      
      public function FeatureScreenPopup()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(!(_loc2_ && Boolean(this)))
            {
               mx_internal::_document = this;
               if(_loc1_ || _loc2_)
               {
               }
               addr50:
               this.width = 785;
               if(!_loc2_)
               {
                  this.height = 430;
                  if(_loc1_)
                  {
                     this.styleName = "featureScreen";
                     if(_loc2_ && _loc1_)
                     {
                     }
                  }
               }
               this.mxmlContentFactory = new DeferredInstanceFromFunction(this._FeatureScreenPopup_Array1_c);
            }
            return;
         }
         this.showBackButton = false;
         if(_loc1_)
         {
         }
         §§goto(addr50);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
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
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc1_:ArrayCollection = null;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         if(!_loc6_)
         {
            super.commitProperties();
            if(!_loc6_)
            {
               §§push(Boolean(this._featureData));
               if(!(_loc6_ && Boolean(_loc2_)))
               {
                  if(§§pop())
                  {
                     if(!(_loc6_ && Boolean(_loc3_)))
                     {
                        §§pop();
                        if(!(_loc6_ && Boolean(this)))
                        {
                           §§push(this._isDirty);
                           if(_loc7_ || Boolean(_loc2_))
                           {
                           }
                        }
                        addr83:
                        this.flavorText.text = this._featureData.flavourText;
                        if(!(_loc6_ && Boolean(_loc3_)))
                        {
                           addr96:
                           this._maxPage = Math.ceil(this._featureData.numberOfSteps / 3);
                        }
                     }
                  }
                  §§goto(addr68);
               }
               addr68:
               if(§§pop())
               {
                  if(!_loc6_)
                  {
                     this.title = this._featureData.title;
                     if(!(_loc6_ && Boolean(_loc1_)))
                     {
                        §§goto(addr83);
                     }
                  }
                  §§goto(addr96);
               }
               return;
               §§push(§§pop());
            }
         }
         _loc1_ = new ArrayCollection();
         if(!(_loc6_ && Boolean(_loc2_)))
         {
            §§push(this._page);
            if(_loc7_)
            {
               addr184:
               §§push(3);
               if(!(_loc6_ && Boolean(this)))
               {
                  addr199:
                  §§push(§§pop() * §§pop());
                  if(_loc7_)
                  {
                     §§push(§§pop() - 3);
                     if(!(_loc6_ && Boolean(_loc2_)))
                     {
                        §§push(§§pop());
                        if(_loc6_)
                        {
                        }
                        addr200:
                        _loc3_ = §§pop();
                        addr201:
                        while(true)
                        {
                           §§push(_loc2_);
                           if(_loc7_)
                           {
                              §§push(_loc3_);
                              if(_loc7_)
                              {
                                 if(§§pop() > §§pop())
                                 {
                                    if(_loc7_)
                                    {
                                       if(_loc1_.length < 3)
                                       {
                                          if(_loc7_)
                                          {
                                             addr302:
                                             §§push(3);
                                             if(_loc7_)
                                             {
                                                §§push(int(§§pop() - _loc1_.length));
                                                if(!(_loc6_ && Boolean(_loc1_)))
                                                {
                                                   break;
                                                }
                                                addr265:
                                                _loc5_ = §§pop();
                                                if(_loc6_ && Boolean(this))
                                                {
                                                }
                                                addr317:
                                                this.checkScroller();
                                             }
                                             while(true)
                                             {
                                                §§push(_loc4_);
                                             }
                                             addr302:
                                          }
                                          while(true)
                                          {
                                             §§goto(addr302);
                                          }
                                          addr301:
                                       }
                                    }
                                    addr311:
                                    this.featureList.dataProvider = _loc1_;
                                    if(!_loc6_)
                                    {
                                       §§goto(addr317);
                                    }
                                 }
                                 else
                                 {
                                    _loc1_.addItem(this._featureData.stepData[_loc2_]);
                                    if(!(_loc6_ && Boolean(_loc2_)))
                                    {
                                       _loc2_++;
                                       if(!(_loc6_ && Boolean(this)))
                                       {
                                          continue;
                                       }
                                    }
                                 }
                                 §§goto(addr319);
                              }
                              while(true)
                              {
                                 if(§§pop() > §§pop())
                                 {
                                    if(_loc7_ || Boolean(_loc1_))
                                    {
                                    }
                                    §§goto(addr317);
                                 }
                                 else
                                 {
                                    _loc1_.addItem(new FeatureScreenStepDataVo(null,null,null,null,true));
                                    if(_loc7_)
                                    {
                                       _loc5_++;
                                       if(!(_loc6_ && Boolean(this)))
                                       {
                                          §§goto(addr301);
                                       }
                                       else
                                       {
                                          §§goto(addr317);
                                       }
                                    }
                                    §§goto(addr319);
                                 }
                              }
                           }
                           break;
                        }
                        _loc4_ = §§pop();
                        if(!(_loc6_ && Boolean(this)))
                        {
                           §§push(1);
                           if(_loc7_)
                           {
                              §§goto(addr265);
                           }
                           §§goto(addr302);
                        }
                        §§goto(addr319);
                     }
                     addr172:
                     §§push(§§pop());
                     if(!_loc6_)
                     {
                        _loc3_ = §§pop();
                        if(_loc7_)
                        {
                           §§push(_loc3_);
                           if(!_loc6_)
                           {
                              addr181:
                              §§push(this._featureData.numberOfSteps);
                           }
                        }
                        §§goto(addr201);
                     }
                     §§push(§§pop() - 1);
                  }
                  §§goto(addr200);
                  §§push(§§pop());
               }
               if(§§pop() > §§pop() - 1)
               {
                  if(_loc6_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr200);
            }
            _loc2_ = §§pop();
            if(!_loc6_)
            {
               §§push(_loc2_);
               if(!_loc6_)
               {
                  §§push(2);
                  if(!(_loc6_ && Boolean(this)))
                  {
                     §§push(§§pop() + §§pop());
                     if(_loc7_ || Boolean(_loc1_))
                     {
                        §§goto(addr172);
                     }
                     §§goto(addr199);
                  }
                  §§goto(addr184);
               }
               §§goto(addr181);
            }
         }
         §§push(this._featureData.numberOfSteps);
         if(!_loc6_)
         {
            §§goto(addr172);
         }
         §§goto(addr200);
      }
      
      public function set data(param1:FeatureScreenVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._featureData))
            {
               if(_loc3_)
               {
               }
               addr36:
               this._featureData = param1;
               if(_loc3_ || Boolean(param1))
               {
                  invalidateProperties();
               }
            }
            §§goto(addr48);
         }
         this._isDirty = true;
         if(!_loc2_)
         {
            §§goto(addr36);
         }
         addr48:
      }
      
      private function scrollPrev() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            var _loc1_:* = this;
            §§push(_loc1_._page);
            if(!_loc4_)
            {
               §§push(§§pop() - 1);
            }
            var _loc2_:* = §§pop();
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_._page = _loc2_;
            }
            if(_loc3_)
            {
            }
            §§goto(addr74);
         }
         if(this._page <= 0)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               this._page = 1;
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr74);
            }
         }
         invalidateProperties();
         addr74:
      }
      
      private function scrollNext() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            var _loc1_:* = this;
            §§push(_loc1_._page);
            if(!(_loc4_ && Boolean(this)))
            {
               §§push(§§pop() + 1);
            }
            var _loc2_:* = §§pop();
            if(!(_loc4_ && Boolean(_loc1_)))
            {
               _loc1_._page = _loc2_;
            }
            if(_loc4_)
            {
            }
            §§goto(addr68);
         }
         if(this._page > this._maxPage)
         {
            if(!(_loc4_ && Boolean(this)))
            {
               addr68:
               this._page = this._maxPage;
               if(_loc3_ || _loc3_)
               {
                  addr79:
                  invalidateProperties();
               }
               return;
            }
         }
         §§goto(addr79);
      }
      
      private function checkScroller() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            addr287:
            §§push(this.scrollLeft);
            if(!_loc2_)
            {
               addr289:
               §§push(this.scrollLeft);
               if(!_loc2_)
               {
                  §§push(false);
                  if(_loc3_ || _loc3_)
                  {
                     §§push(§§pop());
                     if(!(_loc2_ && _loc3_))
                     {
                        var _loc1_:* = §§pop();
                        addr292:
                        if(!_loc2_)
                        {
                           §§pop().enabled = §§pop();
                           if(!_loc2_)
                           {
                              §§push(_loc1_);
                              if(!_loc2_)
                              {
                                 if(_loc3_ || Boolean(this))
                                 {
                                    §§pop().visible = §§pop();
                                    §§goto(addr300);
                                 }
                                 §§goto(addr295);
                              }
                              §§goto(addr294);
                           }
                           addr293:
                           addr294:
                           addr295:
                           §§pop().visible = §§pop();
                           if(!_loc2_)
                           {
                              §§goto(addr277);
                           }
                           addr300:
                           if(_loc3_)
                           {
                              §§push(this.scrollRight);
                              if(!_loc2_)
                              {
                                 addr211:
                                 §§push(this.scrollRight);
                                 if(_loc3_ || _loc2_)
                                 {
                                    §§push(false);
                                    if(!(_loc2_ && _loc3_))
                                    {
                                       §§push(§§pop());
                                       if(!(_loc2_ && _loc2_))
                                       {
                                          _loc1_ = §§pop();
                                          addr214:
                                          if(!(_loc2_ && _loc3_))
                                          {
                                             §§pop().enabled = §§pop();
                                             if(_loc3_ || _loc1_)
                                             {
                                                §§push(_loc1_);
                                                if(!(_loc2_ && Boolean(this)))
                                                {
                                                   if(_loc3_ || Boolean(this))
                                                   {
                                                      §§pop().visible = §§pop();
                                                      addr225:
                                                      if(!(_loc2_ && Boolean(this)))
                                                      {
                                                         §§push(this._page);
                                                         if(!(_loc2_ && _loc3_))
                                                         {
                                                            §§push(1);
                                                            if(!(_loc2_ && _loc1_))
                                                            {
                                                               addr277:
                                                               §§push(§§pop() == §§pop());
                                                               if(_loc3_ || _loc2_)
                                                               {
                                                                  §§push(§§pop());
                                                                  if(_loc3_ || _loc2_)
                                                                  {
                                                                     if(§§pop())
                                                                     {
                                                                        if(_loc3_)
                                                                        {
                                                                           §§pop();
                                                                           if(_loc3_)
                                                                           {
                                                                              §§push(this._maxPage);
                                                                              if(_loc3_ || Boolean(this))
                                                                              {
                                                                                 addr233:
                                                                                 §§push(this._page);
                                                                                 if(!_loc2_)
                                                                                 {
                                                                                    §§push(§§pop() == §§pop());
                                                                                    if(_loc3_ || _loc2_)
                                                                                    {
                                                                                       §§push(!§§pop());
                                                                                       if(_loc3_ || _loc1_)
                                                                                       {
                                                                                       }
                                                                                       addr250:
                                                                                       §§pop();
                                                                                       if(_loc3_ || _loc3_)
                                                                                       {
                                                                                          addr258:
                                                                                          §§push(this._page);
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 §§push(§§pop() == §§pop());
                                                                                 if(_loc3_ || Boolean(this))
                                                                                 {
                                                                                    §§push(§§pop());
                                                                                 }
                                                                                 §§goto(addr250);
                                                                              }
                                                                           }
                                                                        }
                                                                     }
                                                                     if(§§pop())
                                                                     {
                                                                        if(!_loc2_)
                                                                        {
                                                                           §§push(this.scrollRight);
                                                                        }
                                                                        §§goto(addr258);
                                                                     }
                                                                  }
                                                                  if(§§pop())
                                                                  {
                                                                     if(!(_loc2_ && _loc3_))
                                                                     {
                                                                        §§goto(addr250);
                                                                     }
                                                                     addr269:
                                                                     §§push(!§§pop());
                                                                  }
                                                               }
                                                               if(§§pop())
                                                               {
                                                                  if(_loc2_ && _loc2_)
                                                                  {
                                                                  }
                                                               }
                                                               this.setPages();
                                                            }
                                                            addr261:
                                                            §§push(§§pop() == §§pop());
                                                            if(_loc3_ || Boolean(this))
                                                            {
                                                               §§goto(addr269);
                                                            }
                                                            §§goto(addr277);
                                                         }
                                                         addr260:
                                                         §§goto(addr261);
                                                         §§push(1);
                                                      }
                                                      §§push(this._page);
                                                      if(_loc3_)
                                                      {
                                                         §§push(this._maxPage);
                                                         if(_loc3_)
                                                         {
                                                            §§goto(addr233);
                                                         }
                                                         §§goto(addr261);
                                                      }
                                                      §§goto(addr260);
                                                   }
                                                   addr217:
                                                   §§pop().visible = §§pop();
                                                   if(!(_loc2_ && _loc3_))
                                                   {
                                                      §§goto(addr225);
                                                   }
                                                }
                                                addr216:
                                                §§goto(addr217);
                                             }
                                             addr215:
                                             §§goto(addr216);
                                             §§push(_loc1_);
                                          }
                                          §§pop().enabled = §§pop();
                                          §§goto(addr215);
                                       }
                                       addr213:
                                       _loc1_ = §§pop();
                                       §§goto(addr214);
                                    }
                                    addr212:
                                    §§goto(addr213);
                                    §§push(§§pop());
                                 }
                                 §§goto(addr212);
                                 §§push(true);
                              }
                              §§goto(addr211);
                              §§push(this.scrollRight);
                           }
                           return;
                           §§push(_loc1_);
                        }
                        §§pop().enabled = §§pop();
                        §§goto(addr293);
                     }
                     addr291:
                     _loc1_ = §§pop();
                     §§goto(addr292);
                  }
                  addr290:
                  §§goto(addr291);
                  §§push(§§pop());
               }
               §§goto(addr290);
               §§push(true);
            }
            §§goto(addr289);
            §§push(this.scrollLeft);
         }
         §§goto(addr287);
         §§push(this.scrollLeft);
      }
      
      private function setPages() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:* = "";
         var _loc2_:int = 1;
         loop0:
         while(true)
         {
            §§push(_loc2_);
            if(!_loc4_)
            {
               while(true)
               {
                  §§push(this._maxPage);
                  if(_loc3_)
                  {
                     if(§§pop() > §§pop())
                     {
                        if(!(_loc4_ && Boolean(_loc1_)))
                        {
                           addr214:
                           §§push(this.pageLabel);
                           if(_loc3_)
                           {
                              §§pop().text = _loc1_;
                              addr211:
                              if(!_loc4_)
                              {
                                 addr173:
                                 §§push(this._maxPage);
                                 break loop0;
                              }
                           }
                           §§pop().visible = true;
                        }
                        §§push(this.pageLabel);
                        if(_loc3_ || Boolean(this))
                        {
                           §§push(false);
                           if(!(_loc4_ && Boolean(_loc2_)))
                           {
                              §§pop().visible = §§pop();
                              if(!(_loc4_ && _loc3_))
                              {
                                 §§goto(addr211);
                              }
                           }
                        }
                        else
                        {
                           §§goto(addr214);
                        }
                        §§goto(addr214);
                     }
                     §§push(_loc2_);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§push(this._page);
                        if(!(_loc4_ && _loc3_))
                        {
                           if(§§pop() == §§pop())
                           {
                              if(_loc3_ || Boolean(this))
                              {
                                 addr97:
                                 §§push(_loc1_);
                                 if(!(_loc4_ && Boolean(this)))
                                 {
                                    §§push("   ");
                                    if(!(_loc4_ && Boolean(_loc2_)))
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(!_loc4_)
                                       {
                                          §§push("<FONT Face=\'Arial Black\' Size=\'16\' Color=\'#36696f\' >");
                                          if(!_loc4_)
                                          {
                                             §§push(§§pop() + §§pop());
                                             if(_loc3_)
                                             {
                                                §§push(_loc2_);
                                                if(!_loc4_)
                                                {
                                                   §§push(§§pop() + §§pop());
                                                   if(_loc3_)
                                                   {
                                                      §§push("</FONT>");
                                                      if(!(_loc4_ && Boolean(this)))
                                                      {
                                                         §§push(§§pop() + §§pop());
                                                         if(_loc4_ && _loc3_)
                                                         {
                                                         }
                                                      }
                                                   }
                                                }
                                                addr124:
                                                §§push(§§pop() + §§pop());
                                                if(!(_loc4_ && Boolean(this)))
                                                {
                                                   addr132:
                                                   §§push(§§pop() + "</FONT>");
                                                }
                                                _loc1_ = §§pop();
                                                if(!(_loc4_ && _loc3_))
                                                {
                                                   addr142:
                                                   _loc2_++;
                                                   if(_loc3_ || Boolean(this))
                                                   {
                                                      continue loop0;
                                                   }
                                                }
                                             }
                                             _loc1_ = §§pop();
                                             if(_loc3_)
                                             {
                                                §§goto(addr142);
                                             }
                                             §§goto(addr211);
                                          }
                                          addr115:
                                          §§push(§§pop() + §§pop());
                                          if(_loc3_ || Boolean(_loc1_))
                                          {
                                          }
                                          §§goto(addr132);
                                       }
                                       addr107:
                                       §§push("<FONT Face=\'Arial Black\' Size=\'12\' Color=\'#666666\'>");
                                       if(_loc3_ || Boolean(_loc1_))
                                       {
                                          §§goto(addr115);
                                       }
                                       §§goto(addr132);
                                    }
                                    addr123:
                                    §§goto(addr124);
                                    §§push(_loc2_);
                                 }
                                 §§push(§§pop() + §§pop());
                                 if(!_loc4_)
                                 {
                                    §§goto(addr107);
                                 }
                                 §§goto(addr123);
                              }
                              §§goto(addr173);
                           }
                           else
                           {
                              §§push(_loc1_);
                           }
                           §§goto(addr97);
                           §§push("   ");
                        }
                        break;
                     }
                     continue;
                     §§goto(addr216);
                  }
                  break;
               }
               addr176:
               if(§§pop() == §§pop())
               {
                  if(_loc3_)
                  {
                     §§goto(addr179);
                  }
                  addr216:
                  return;
               }
               §§push(this.pageLabel);
               §§goto(addr214);
            }
            break;
         }
         §§goto(addr176);
         §§push(1);
      }
      
      private function _FeatureScreenPopup_Array1_c() : Array
      {
         return [this._FeatureScreenPopup_VGroup1_c()];
      }
      
      private function _FeatureScreenPopup_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.width = 740;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.gap = 0;
                  if(!_loc3_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc2_)
                     {
                     }
                  }
                  addr103:
                  _loc1_.document = this;
               }
               _loc1_.mxmlContent = [this._FeatureScreenPopup_Group1_c(),this._FeatureScreenPopup_LocaLabel1_i(),this._FeatureScreenPopup_HGroup1_i(),this._FeatureScreenPopup_Group4_c(),this._FeatureScreenPopup_LocaLabel2_i()];
               addr66:
               if(!(_loc3_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
               }
               §§goto(addr103);
            }
            §§goto(addr106);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc2_)
         {
            §§goto(addr66);
         }
         addr106:
         return _loc1_;
      }
      
      private function _FeatureScreenPopup_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.width = 700;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.height = 30;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _FeatureScreenPopup_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.percentWidth = 90;
            if(_loc3_)
            {
               _loc1_.maxHeight = 32;
               if(_loc2_)
               {
               }
               addr89:
               this.flavorText = _loc1_;
               if(!_loc2_)
               {
                  addr94:
                  BindingManager.executeBindings(this,"flavorText",this.flavorText);
               }
            }
            _loc1_.minHeight = 20;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.styleName = "flavorText";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.text = "";
                  if(_loc3_)
                  {
                     _loc1_.id = "flavorText";
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                           §§goto(addr94);
                        }
                     }
                  }
               }
               §§goto(addr89);
            }
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr89);
            }
            §§goto(addr94);
         }
         return _loc1_;
      }
      
      private function _FeatureScreenPopup_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.width = 740;
            if(!_loc3_)
            {
               _loc1_.gap = -8;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_ && _loc2_)
                  {
                  }
                  addr72:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
                  addr99:
                  this.itemListGroup = _loc1_;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr115);
               }
               §§goto(addr109);
            }
            _loc1_.mxmlContent = [this._FeatureScreenPopup_Group2_i(),this._FeatureScreenPopup_HGroup2_i(),this._FeatureScreenPopup_Group3_i()];
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.id = "itemListGroup";
               if(_loc2_)
               {
                  §§goto(addr72);
               }
               §§goto(addr99);
            }
         }
         _loc1_.document = this;
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr72);
         }
         addr109:
         BindingManager.executeBindings(this,"itemListGroup",this.itemListGroup);
         addr115:
         return _loc1_;
      }
      
      private function _FeatureScreenPopup_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.width = 50;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._FeatureScreenPopup_DynamicImageButton1_i()];
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr86);
            }
            §§goto(addr70);
         }
         _loc1_.id = "scrollerLeft";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  addr70:
                  _loc1_.document = this;
                  if(!_loc3_)
                  {
                     addr75:
                     this.scrollerLeft = _loc1_;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr86);
                  }
                  BindingManager.executeBindings(this,"scrollerLeft",this.scrollerLeft);
                  §§goto(addr86);
               }
            }
            §§goto(addr75);
         }
         addr86:
         return _loc1_;
      }
      
      private function _FeatureScreenPopup_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.styleName = "listLeft";
            if(!_loc2_)
            {
               _loc1_.right = 0;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.top = 100;
                  if(_loc2_)
                  {
                  }
                  addr64:
                  _loc1_.id = "scrollLeft";
                  if(!(_loc2_ && Boolean(this)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc3_ || Boolean(this))
                           {
                           }
                        }
                     }
                     addr101:
                     this.scrollLeft = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr112);
               }
            }
            BindingManager.executeBindings(this,"scrollLeft",this.scrollLeft);
            addr112:
            return _loc1_;
         }
         _loc1_.addEventListener("click",this.__scrollLeft_click);
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr64);
         }
         §§goto(addr101);
      }
      
      public function __scrollLeft_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this.scrollPrev();
         }
      }
      
      private function _FeatureScreenPopup_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.minWidth = 690;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.mxmlContent = [this._FeatureScreenPopup_List1_i()];
                  if(_loc2_)
                  {
                  }
               }
               addr63:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr90);
               }
               §§goto(addr80);
            }
            _loc1_.document = this;
            if(_loc2_)
            {
               addr80:
               this.listGroup = _loc1_;
               if(_loc2_ || Boolean(this))
               {
               }
            }
            §§goto(addr90);
         }
         _loc1_.id = "listGroup";
         if(_loc2_ || _loc2_)
         {
            §§goto(addr63);
         }
         addr90:
         BindingManager.executeBindings(this,"listGroup",this.listGroup);
         return _loc1_;
      }
      
      private function _FeatureScreenPopup_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(_loc3_)
         {
            _loc1_.itemRenderer = this._FeatureScreenPopup_ClassFactory1_c();
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.layout = this._FeatureScreenPopup_HorizontalLayout1_c();
               if(_loc3_)
               {
                  _loc1_.setStyle("skinClass",FeatureListSkin);
                  if(_loc3_)
                  {
                     _loc1_.id = "featureList";
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr88);
            }
            §§goto(addr67);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr67:
               _loc1_.document = this;
               if(!(_loc2_ && _loc3_))
               {
                  addr77:
                  this.featureList = _loc1_;
                  if(!_loc2_)
                  {
                     BindingManager.executeBindings(this,"featureList",this.featureList);
                  }
               }
               §§goto(addr88);
            }
            addr88:
            return _loc1_;
         }
         §§goto(addr77);
      }
      
      private function _FeatureScreenPopup_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.generator = FeatureScreenItemRenderer;
         }
         return _loc1_;
      }
      
      private function _FeatureScreenPopup_HorizontalLayout1_c() : HorizontalLayout
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HorizontalLayout = new HorizontalLayout();
         if(_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || _loc2_)
            {
               _loc1_.requestedMaxColumnCount = 3;
               if(_loc3_)
               {
                  _loc1_.clipAndEnableScrolling = true;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr72);
               }
            }
            §§goto(addr69);
         }
         _loc1_.useVirtualLayout = false;
         if(_loc3_ || Boolean(this))
         {
            _loc1_.requestedMinColumnCount = 1;
            if(_loc3_)
            {
               addr69:
               _loc1_.gap = -10;
               §§goto(addr72);
            }
         }
         addr72:
         return _loc1_;
      }
      
      private function _FeatureScreenPopup_Group3_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.width = 53;
            if(_loc3_ || _loc3_)
            {
               _loc1_.mxmlContent = [this._FeatureScreenPopup_DynamicImageButton2_i()];
               if(_loc3_ || _loc2_)
               {
                  _loc1_.id = "scrollerRight";
                  if(_loc3_ || _loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                  }
                  addr91:
                  BindingManager.executeBindings(this,"scrollerRight",this.scrollerRight);
               }
               _loc1_.document = this;
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr91);
            }
            this.scrollerRight = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr91);
            }
         }
         return _loc1_;
      }
      
      private function _FeatureScreenPopup_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.styleName = "listRight";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.left = 0;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.top = 100;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr95:
                  this.scrollRight = _loc1_;
                  if(!_loc3_)
                  {
                     BindingManager.executeBindings(this,"scrollRight",this.scrollRight);
                  }
               }
            }
            _loc1_.addEventListener("click",this.__scrollRight_click);
            if(!_loc3_)
            {
               _loc1_.id = "scrollRight";
               if(_loc2_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr95);
         }
         return _loc1_;
      }
      
      public function __scrollRight_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.scrollNext();
         }
      }
      
      private function _FeatureScreenPopup_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.height = 10;
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr62);
            }
         }
         _loc1_.document = this;
         addr62:
         return _loc1_;
      }
      
      private function _FeatureScreenPopup_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.id = "pageLabel";
            if(_loc3_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr69);
               }
            }
            _loc1_.document = this;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr69);
         }
         this.pageLabel = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr69);
         }
         addr69:
         BindingManager.executeBindings(this,"pageLabel",this.pageLabel);
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get featureList() : List
      {
         return this._377211724featureList;
      }
      
      public function set featureList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._377211724featureList;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._377211724featureList = param1;
                  if(_loc3_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"featureList",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get flavorText() : LocaLabel
      {
         return this._1684755691flavorText;
      }
      
      public function set flavorText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1684755691flavorText;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1684755691flavorText = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavorText",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get itemListGroup() : HGroup
      {
         return this._1055224494itemListGroup;
      }
      
      public function set itemListGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1055224494itemListGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr72);
         }
         this._1055224494itemListGroup = param1;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(param1))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemListGroup",_loc2_,param1));
               }
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get listGroup() : HGroup
      {
         return this._1246295935listGroup;
      }
      
      public function set listGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1246295935listGroup;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1246295935listGroup = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               addr70:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"listGroup",_loc2_,param1));
            }
            §§goto(addr78);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               §§goto(addr70);
            }
         }
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get pageLabel() : LocaLabel
      {
         return this._865758629pageLabel;
      }
      
      public function set pageLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._865758629pageLabel;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._865758629pageLabel = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"pageLabel",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollLeft() : DynamicImageButton
      {
         return this._66047092scrollLeft;
      }
      
      public function set scrollLeft(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._66047092scrollLeft;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollLeft",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._66047092scrollLeft = param1;
         if(_loc4_ || Boolean(param1))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr68:
            return;
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollRight() : DynamicImageButton
      {
         return this._2053120847scrollRight;
      }
      
      public function set scrollRight(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2053120847scrollRight;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._2053120847scrollRight = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollRight",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollerLeft() : Group
      {
         return this._226305183scrollerLeft;
      }
      
      public function set scrollerLeft(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._226305183scrollerLeft;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._226305183scrollerLeft = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollerLeft",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollerRight() : Group
      {
         return this._1580134914scrollerRight;
      }
      
      public function set scrollerRight(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1580134914scrollerRight;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1580134914scrollerRight = param1;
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollerRight",_loc2_,param1));
         addr63:
      }
   }
}

