package net.bigpoint.cityrama.view.emergencyTV.components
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
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.as3toolbox.bitmapclip.BitmapClip;
   import net.bigpoint.cityrama.model.emergencyTV.vo.TVShowVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.events.BriskMCDynaLibEvent;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeLoadServiceDynamic;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   
   public class NewsComponent extends Group
   {
      private var _3141bg:BriskMCDynaLib;
      
      private var _427039519reporter:BriskMCDynaLib;
      
      private var _125094546screen_on:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _newsData:TVShowVo;
      
      private var _dataDirty:Boolean;
      
      private var _reporterLoaded:Boolean;
      
      private var _bgLoaded:Boolean;
      
      private var _professionalLoaded:Boolean;
      
      public function NewsComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc2_)
            {
            }
            §§goto(addr53);
         }
         mx_internal::_document = this;
         if(_loc2_ || _loc2_)
         {
            this.height = 168;
            if(_loc2_)
            {
               §§goto(addr53);
            }
            addr53:
            this.width = 257;
            if(_loc2_ || _loc1_)
            {
               addr63:
               this.mxmlContent = [this._NewsComponent_Group2_c()];
            }
            return;
         }
         §§goto(addr63);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
            return;
         }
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
      
      private function loadLibs(param1:Array) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:FileRuntimeLoadServiceDynamic = FileRuntimeLoadServiceDynamic.getInstance();
         if(!_loc3_)
         {
            _loc2_.checkSWFArrayLoaded(param1,param1[0].toString());
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super.commitProperties();
            if(_loc1_)
            {
               §§push(this._dataDirty);
               if(!_loc2_)
               {
                  if(§§pop())
                  {
                     if(!_loc2_)
                     {
                        this._dataDirty = false;
                        if(_loc1_)
                        {
                           if(this._newsData)
                           {
                              if(!_loc2_)
                              {
                                 this.loadLibs([this._newsData.backGroundlibName,this._newsData.backGroundlibName]);
                                 if(_loc1_ || _loc2_)
                                 {
                                    this.loadLibs([this._newsData.reporterLib,this._newsData.reporterLib]);
                                    if(_loc1_ || Boolean(this))
                                    {
                                    }
                                 }
                              }
                              addr160:
                              §§push(this.reporter);
                              if(!_loc2_)
                              {
                                 addr166:
                                 §§pop().addEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.onPersonLoadComplete);
                                 addr164:
                                 if(_loc2_)
                                 {
                                 }
                                 addr469:
                                 if(Boolean(this.visible))
                                 {
                                    if(_loc1_ || _loc2_)
                                    {
                                       addr477:
                                       §§push(this.bg);
                                       if(_loc1_)
                                       {
                                          addr525:
                                          §§push(§§pop().bitmapClip);
                                          if(!(_loc2_ && _loc2_))
                                          {
                                             addr489:
                                             §§pop().stop();
                                             if(!_loc2_)
                                             {
                                                addr492:
                                                §§push(this.bg);
                                                if(!(_loc2_ && Boolean(this)))
                                                {
                                                   §§push(§§pop().bitmapClip);
                                                   if(_loc1_ || Boolean(this))
                                                   {
                                                      addr519:
                                                      §§pop().fps = this._newsData.backGroundFrameRate;
                                                      if(_loc1_)
                                                      {
                                                      }
                                                   }
                                                }
                                             }
                                             §§push(this.bg);
                                          }
                                          §§pop().playbackMode = BitmapClip.PLAYBACK_YOYO;
                                       }
                                       §§goto(addr525);
                                       §§push(§§pop().bitmapClip);
                                    }
                                 }
                              }
                              else
                              {
                                 addr181:
                                 §§push(§§pop().bitmapClip);
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    §§push(§§pop());
                                    if(!(_loc2_ && Boolean(this)))
                                    {
                                       §§push(§§pop());
                                       if(_loc1_ || Boolean(this))
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc2_ && Boolean(this))
                                             {
                                             }
                                             §§goto(addr469);
                                          }
                                       }
                                       addr450:
                                       if(§§pop())
                                       {
                                          if(!(_loc2_ && Boolean(this)))
                                          {
                                             addr458:
                                             §§pop();
                                             if(!(_loc2_ && Boolean(this)))
                                             {
                                                §§goto(addr469);
                                             }
                                             §§goto(addr492);
                                          }
                                       }
                                       §§goto(addr469);
                                    }
                                    addr221:
                                    if(§§pop())
                                    {
                                       if(_loc1_)
                                       {
                                          addr224:
                                          §§push(this.reporter);
                                          if(!(_loc2_ && _loc1_))
                                          {
                                             addr233:
                                             §§push(§§pop().bitmapClip);
                                             if(_loc1_)
                                             {
                                                §§pop().stop();
                                                if(!_loc2_)
                                                {
                                                   §§push(this.reporter);
                                                   if(_loc1_)
                                                   {
                                                   }
                                                   addr282:
                                                   §§push(§§pop().bitmapClip);
                                                   if(!(_loc2_ && Boolean(this)))
                                                   {
                                                      §§push(BitmapClip.PLAYBACK_YOYO);
                                                      if(_loc1_)
                                                      {
                                                         §§pop().playbackMode = §§pop();
                                                         if(_loc1_ || _loc1_)
                                                         {
                                                            addr304:
                                                            §§push(this.reporter.bitmapClip);
                                                            if(_loc1_ || _loc1_)
                                                            {
                                                            }
                                                            §§goto(addr525);
                                                         }
                                                      }
                                                      §§goto(addr525);
                                                   }
                                                   §§push(§§pop());
                                                   if(!_loc2_)
                                                   {
                                                      §§goto(addr450);
                                                      §§push(§§pop());
                                                   }
                                                   §§goto(addr469);
                                                }
                                             }
                                          }
                                          §§push(§§pop().bitmapClip);
                                          if(!_loc2_)
                                          {
                                             §§push(this._newsData);
                                             if(_loc1_ || _loc1_)
                                             {
                                                §§push(§§pop().reporterFrameRate);
                                                if(_loc1_ || _loc2_)
                                                {
                                                   §§pop().fps = §§pop();
                                                   if(!(_loc2_ && _loc1_))
                                                   {
                                                      §§push(this.reporter);
                                                      if(!_loc2_)
                                                      {
                                                         §§goto(addr282);
                                                      }
                                                      §§goto(addr304);
                                                   }
                                                }
                                             }
                                             §§goto(addr519);
                                          }
                                       }
                                       addr332:
                                       §§push(this.bg);
                                       if(!(_loc2_ && Boolean(this)))
                                       {
                                          §§push(this._newsData);
                                          if(_loc1_ || _loc2_)
                                          {
                                             §§push(§§pop().swfName);
                                             if(!_loc2_)
                                             {
                                                §§pop().dynaSWFName = §§pop();
                                                if(_loc1_ || _loc2_)
                                                {
                                                }
                                             }
                                             addr404:
                                             §§pop().dynaMCSourceName = §§pop();
                                             if(!_loc2_)
                                             {
                                                §§push(this.bg);
                                                if(_loc1_ || Boolean(this))
                                                {
                                                   addr418:
                                                   §§pop().addEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.onBGLoadComplete);
                                                   addr416:
                                                   if(_loc2_ && _loc1_)
                                                   {
                                                      §§goto(addr477);
                                                   }
                                                   else
                                                   {
                                                      addr428:
                                                   }
                                                }
                                                else
                                                {
                                                   addr438:
                                                   §§push(§§pop().bitmapClip);
                                                   if(!(_loc2_ && Boolean(this)))
                                                   {
                                                      §§goto(addr282);
                                                   }
                                                }
                                             }
                                             §§goto(addr489);
                                          }
                                          addr379:
                                          §§push(§§pop().backGroundlibName);
                                          if(!_loc2_)
                                          {
                                             §§pop().dynaLibName = §§pop();
                                             if(_loc1_ || Boolean(this))
                                             {
                                                §§push(this.bg);
                                                if(_loc1_)
                                                {
                                                }
                                                §§goto(addr416);
                                             }
                                             §§goto(addr477);
                                          }
                                          §§goto(addr404);
                                       }
                                       §§push(this._newsData.backGroundMC);
                                       if(_loc1_ || _loc1_)
                                       {
                                          §§goto(addr404);
                                       }
                                       §§goto(addr418);
                                    }
                                 }
                                 §§pop().play();
                                 if(_loc2_ && Boolean(this))
                                 {
                                 }
                              }
                           }
                        }
                        addr320:
                        §§push(this._bgLoaded);
                        if(!_loc2_)
                        {
                           addr324:
                           if(!§§pop())
                           {
                              if(_loc1_ || _loc1_)
                              {
                                 §§goto(addr332);
                              }
                              §§goto(addr492);
                           }
                           else
                           {
                              §§push(this.bg);
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§goto(addr438);
                              }
                           }
                           §§goto(addr525);
                        }
                        §§goto(addr458);
                     }
                     §§push(this.bg);
                     if(!(_loc2_ && _loc2_))
                     {
                        §§push(this._newsData);
                        if(!(_loc2_ && _loc1_))
                        {
                           §§goto(addr379);
                        }
                        §§goto(addr332);
                     }
                     §§goto(addr438);
                  }
                  return;
               }
               §§pop();
               if(!_loc2_)
               {
                  addr216:
                  §§push(Boolean(this.visible));
                  if(!_loc2_)
                  {
                     §§goto(addr221);
                  }
                  §§goto(addr458);
               }
               §§goto(addr492);
            }
            §§push(this._reporterLoaded);
            if(!_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc1_ || _loc2_)
                  {
                     §§push(this.reporter);
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§push(this._newsData);
                        if(_loc1_ || _loc2_)
                        {
                           §§push(§§pop().reporterSwfName);
                           if(_loc1_ || Boolean(this))
                           {
                              §§pop().dynaSWFName = §§pop();
                              if(_loc1_)
                              {
                                 §§push(this.reporter);
                                 if(!(_loc2_ && _loc1_))
                                 {
                                    §§push(this._newsData);
                                    if(_loc1_ || Boolean(this))
                                    {
                                       §§push(§§pop().reporterLib);
                                       if(!_loc2_)
                                       {
                                          §§pop().dynaLibName = §§pop();
                                          if(!(_loc2_ && _loc2_))
                                          {
                                             §§push(this.reporter);
                                             if(!_loc2_)
                                             {
                                                §§push(this._newsData);
                                             }
                                             §§goto(addr181);
                                          }
                                       }
                                       §§goto(addr166);
                                    }
                                 }
                                 §§goto(addr164);
                              }
                              §§goto(addr216);
                           }
                           addr157:
                           §§pop().dynaMCSourceName = §§pop();
                           if(!_loc2_)
                           {
                              §§goto(addr160);
                           }
                           §§goto(addr224);
                        }
                        §§push(§§pop().reporterMC);
                        if(_loc1_ || _loc2_)
                        {
                           §§goto(addr157);
                        }
                        §§goto(addr166);
                     }
                     §§goto(addr224);
                  }
                  §§goto(addr428);
               }
               else
               {
                  §§push(this.reporter);
                  if(!(_loc2_ && _loc2_))
                  {
                     §§goto(addr181);
                  }
               }
               §§goto(addr233);
            }
            §§goto(addr324);
         }
         §§goto(addr320);
      }
      
      private function onPersonLoadComplete(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._reporterLoaded = true;
            if(_loc3_ && _loc2_)
            {
            }
            addr86:
            §§push(this.reporter);
            if(_loc2_)
            {
               addr90:
               §§push(§§pop().bitmapClip);
               if(_loc2_)
               {
                  addr100:
                  §§pop().playbackMode = BitmapClip.PLAYBACK_YOYO;
                  §§goto(addr123);
               }
               §§goto(addr113);
            }
            addr113:
            §§pop().play();
            if(_loc2_ || Boolean(this))
            {
               this.checkAllLoaded();
            }
            addr123:
            if(_loc2_ || Boolean(this))
            {
               addr110:
               §§push(this.reporter);
            }
            return;
            §§push(§§pop().bitmapClip);
         }
         §§push(this.reporter);
         if(!_loc3_)
         {
            §§pop().removeEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.onPersonLoadComplete);
            if(_loc2_)
            {
               §§push(this.reporter);
               if(_loc2_ || Boolean(this))
               {
               }
               addr72:
               §§push(§§pop().bitmapClip);
               if(!_loc3_)
               {
                  addr75:
                  §§pop().fps = this._newsData.reporterFrameRate;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr110);
               }
               §§goto(addr100);
            }
            §§goto(addr86);
         }
         §§push(§§pop().bitmapClip);
         if(!_loc3_)
         {
            §§pop().stop();
            if(_loc2_ || _loc2_)
            {
               §§push(this.reporter);
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr72);
               }
               §§goto(addr90);
            }
            §§goto(addr100);
         }
         §§goto(addr75);
      }
      
      private function checkAllLoaded() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            §§push(this._reporterLoaded);
            if(_loc3_)
            {
               §§push(§§pop());
               if(!(_loc2_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr64);
               }
               §§pop();
               if(!_loc2_)
               {
                  §§push(this._bgLoaded);
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr64);
            }
            addr64:
            if(§§pop())
            {
               if(_loc3_)
               {
               }
            }
            return;
            §§push(§§pop());
         }
         var _loc1_:*;
         this.screen_on.visible = _loc1_ = true;
         §§push(this.reporter);
         §§push(this.bg);
         §§push(_loc1_);
         if(_loc3_)
         {
            _loc1_ = §§pop();
            §§push(_loc1_);
         }
         §§pop().visible = §§pop();
         §§pop().visible = _loc1_;
         §§goto(addr64);
      }
      
      private function onBGLoadComplete(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this._bgLoaded = true;
            if(_loc3_)
            {
               §§push(this.bg);
               if(!_loc2_)
               {
                  §§pop().removeEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.onPersonLoadComplete);
                  if(_loc3_)
                  {
                  }
                  addr92:
                  this.checkAllLoaded();
               }
               addr63:
               §§push(§§pop().bitmapClip);
               if(_loc3_)
               {
                  addr73:
                  §§pop().fps = this._newsData.backGroundFrameRate;
                  if(_loc3_ || Boolean(this))
                  {
                     addr86:
                     §§push(this.bg.bitmapClip);
                  }
                  §§goto(addr92);
               }
               §§pop().playbackMode = BitmapClip.PLAYBACK_YOYO;
               if(_loc3_)
               {
                  §§goto(addr92);
               }
            }
            return;
         }
         §§push(this.bg);
         if(!(_loc2_ && _loc3_))
         {
            §§push(§§pop().bitmapClip);
            if(_loc3_)
            {
               §§pop().stop();
               if(_loc3_)
               {
                  §§push(this.bg);
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr86);
            }
            §§goto(addr73);
         }
         §§goto(addr63);
      }
      
      public function set newsData(param1:TVShowVo) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param1)))
         {
            §§push(RandomUtilities.isEqual(param1,this._newsData));
            if(_loc3_ || Boolean(param1))
            {
               if(!§§pop())
               {
                  if(_loc3_ || _loc3_)
                  {
                     this._dataDirty = true;
                     if(_loc4_ && Boolean(this))
                     {
                     }
                     addr145:
                     this._reporterLoaded = false;
                     if(!_loc4_)
                     {
                        addr150:
                        this._newsData = param1;
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                     invalidateProperties();
                  }
                  §§push(RandomUtilities.isEqual(param1.backGroundMC,this.bg.dynaMCSourceName));
                  if(_loc3_)
                  {
                  }
                  addr108:
                  if(!§§pop())
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                     §§goto(addr145);
                  }
                  §§goto(addr150);
               }
               §§goto(addr162);
            }
            if(!§§pop())
            {
               if(_loc3_)
               {
                  var _loc2_:*;
                  this.bg.dynaSWFName = _loc2_ = null;
                  §§push(this.bg);
                  §§push(this.bg);
                  §§push(_loc2_);
                  if(_loc3_)
                  {
                     _loc2_ = §§pop();
                     §§push(_loc2_);
                  }
                  §§pop().dynaMCSourceName = §§pop();
                  §§pop().dynaLibName = _loc2_;
                  if(_loc3_)
                  {
                  }
               }
               this._bgLoaded = false;
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr145);
            }
            §§goto(addr108);
            §§push(RandomUtilities.isEqual(param1.reporterMC,this.reporter.dynaMCSourceName));
         }
         this.reporter.dynaSWFName = _loc2_ = null;
         §§push(this.reporter);
         §§push(this.reporter);
         §§push(_loc2_);
         if(_loc3_)
         {
            _loc2_ = §§pop();
            §§push(_loc2_);
         }
         §§pop().dynaMCSourceName = §§pop();
         §§pop().dynaLibName = _loc2_;
         if(_loc3_)
         {
            §§goto(addr145);
         }
         addr162:
      }
      
      public function stopClips(param1:Boolean = true) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this.bg);
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(§§pop().bitmapClip);
               if(_loc2_)
               {
                  §§push(§§pop());
                  if(_loc2_ || _loc3_)
                  {
                     if(§§pop())
                     {
                        if(_loc2_ || Boolean(this))
                        {
                        }
                        addr76:
                        if(§§pop())
                        {
                           if(!_loc3_)
                           {
                              addr79:
                              §§push(this.bg);
                              if(!_loc3_)
                              {
                                 §§push(§§pop().bitmapClip);
                                 if(_loc2_)
                                 {
                                    §§pop().stop();
                                    if(_loc2_ || _loc3_)
                                    {
                                       addr94:
                                       §§push(this.reporter);
                                       if(_loc2_ || _loc2_)
                                       {
                                          §§push(§§pop().bitmapClip);
                                          if(_loc2_ || Boolean(this))
                                          {
                                          }
                                       }
                                       addr195:
                                       §§push(§§pop().bitmapClip);
                                       if(_loc3_)
                                       {
                                       }
                                       addr235:
                                       §§pop().playbackMode = BitmapClip.PLAYBACK_YOYO;
                                       addr233:
                                       if(_loc3_)
                                       {
                                       }
                                       §§goto(addr242);
                                    }
                                    addr241:
                                    this.reporter.bitmapClip.play();
                                    §§goto(addr242);
                                 }
                              }
                              addr198:
                              §§pop().stop();
                              if(!(_loc3_ && _loc2_))
                              {
                                 addr206:
                                 §§push(this.reporter);
                                 if(_loc2_)
                                 {
                                    §§push(§§pop().bitmapClip);
                                    if(_loc2_)
                                    {
                                       §§goto(addr223);
                                    }
                                    §§goto(addr241);
                                 }
                                 addr230:
                                 §§push(§§pop().bitmapClip);
                                 if(_loc2_)
                                 {
                                    §§goto(addr233);
                                 }
                                 §§goto(addr241);
                              }
                              §§push(this.reporter);
                              if(_loc2_)
                              {
                                 §§goto(addr230);
                              }
                              §§goto(addr241);
                           }
                           addr191:
                           §§push(this.reporter);
                           if(_loc2_)
                           {
                              §§goto(addr195);
                           }
                           §§goto(addr230);
                        }
                        else
                        {
                           §§push(this.bg);
                           if(_loc2_)
                           {
                           }
                        }
                        §§push(§§pop().bitmapClip);
                        if(_loc2_)
                        {
                           addr174:
                           §§push(BitmapClip.PLAYBACK_YOYO);
                           if(_loc2_ || _loc3_)
                           {
                              §§pop().playbackMode = §§pop();
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§goto(addr191);
                              }
                              §§goto(addr241);
                           }
                           §§goto(addr235);
                        }
                        §§goto(addr195);
                     }
                     addr72:
                     if(§§pop())
                     {
                        if(!_loc3_)
                        {
                           §§goto(addr76);
                           §§push(param1);
                        }
                        §§goto(addr79);
                     }
                     §§goto(addr195);
                  }
                  §§pop();
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr94);
               }
               §§pop().stop();
               if(!(_loc2_ || param1))
               {
                  addr169:
                  §§goto(addr76);
                  §§push(this.bg);
               }
               §§goto(addr94);
            }
            §§push(§§pop().bitmapClip);
            if(_loc2_)
            {
               §§pop().stop();
               if(!_loc3_)
               {
                  §§push(this.bg);
                  if(!_loc3_)
                  {
                     §§push(§§pop().bitmapClip);
                     if(_loc2_ || _loc3_)
                     {
                        §§push(this._newsData);
                        if(!_loc3_)
                        {
                           §§push(§§pop().backGroundFrameRate);
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§pop().fps = §§pop();
                              if(!(_loc3_ && _loc3_))
                              {
                                 §§goto(addr169);
                              }
                              §§goto(addr206);
                           }
                        }
                        §§goto(addr223);
                     }
                     §§goto(addr174);
                  }
                  §§goto(addr76);
               }
               §§goto(addr79);
            }
            §§goto(addr198);
         }
         §§push(this.reporter);
         if(_loc2_ || _loc3_)
         {
            §§push(§§pop().bitmapClip);
            if(_loc2_ || Boolean(this))
            {
               §§push(§§pop());
               if(_loc2_)
               {
                  §§goto(addr72);
               }
               §§goto(addr76);
            }
            addr223:
            §§pop().fps = this._newsData.reporterFrameRate;
            if(_loc3_)
            {
            }
            addr242:
            return;
         }
         §§goto(addr206);
      }
      
      private function _NewsComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._NewsComponent_BriskImageDynaLib1_c(),this._NewsComponent_BriskImageDynaLib2_c(),this._NewsComponent_BriskMCDynaLib1_i(),this._NewsComponent_Group3_c(),this._NewsComponent_BriskImageDynaLib3_i()];
            if(_loc2_)
            {
            }
            §§goto(addr66);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _NewsComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_emergency";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "news_frame_bottom";
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc3_)
               {
               }
            }
            §§goto(addr50);
         }
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      private function _NewsComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_emergency";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "news_screen";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.left = 8;
                  if(_loc2_)
                  {
                  }
                  addr73:
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.document = this;
                     }
                  }
               }
               _loc1_.bottom = 20;
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr73);
               }
            }
         }
         return _loc1_;
      }
      
      private function _NewsComponent_BriskMCDynaLib1_i() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc3_)
         {
            _loc1_.left = 8;
            if(_loc2_)
            {
            }
            §§goto(addr76);
         }
         _loc1_.visible = false;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.bottom = 20;
            if(_loc2_ || _loc2_)
            {
               _loc1_.createBitmapClip = true;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr103);
            }
            §§goto(addr76);
         }
         _loc1_.id = "bg";
         if(!(_loc3_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr76);
               }
               §§goto(addr103);
            }
            §§goto(addr93);
         }
         addr76:
         _loc1_.document = this;
         if(_loc2_ || Boolean(_loc1_))
         {
            addr93:
            this.bg = _loc1_;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr103:
               BindingManager.executeBindings(this,"bg",this.bg);
            }
         }
         return _loc1_;
      }
      
      private function _NewsComponent_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.bottom = 20;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            addr71:
            _loc1_.document = this;
            §§goto(addr74);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.mxmlContent = [this._NewsComponent_BriskMCDynaLib2_i()];
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
            }
            addr74:
            return _loc1_;
         }
         §§goto(addr71);
      }
      
      private function _NewsComponent_BriskMCDynaLib2_i() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.left = 8;
            if(_loc3_)
            {
               _loc1_.visible = false;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.createBitmapClip = true;
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.id = "reporter";
                     if(_loc3_)
                     {
                     }
                     §§goto(addr95);
                  }
                  addr84:
                  this.reporter = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr95);
               }
               §§goto(addr89);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr89:
               BindingManager.executeBindings(this,"reporter",this.reporter);
               §§goto(addr95);
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            §§goto(addr84);
         }
         addr95:
         return _loc1_;
      }
      
      private function _NewsComponent_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_emergency";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "news_screen_lines";
               if(_loc2_ && Boolean(this))
               {
               }
            }
            _loc1_.left = 8;
            if(!_loc2_)
            {
               _loc1_.visible = false;
               if(_loc2_)
               {
               }
               §§goto(addr95);
            }
            _loc1_.bottom = 20;
            if(!_loc2_)
            {
               _loc1_.id = "screen_on";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            addr84:
            this.screen_on = _loc1_;
            if(_loc3_)
            {
               BindingManager.executeBindings(this,"screen_on",this.screen_on);
            }
            §§goto(addr95);
         }
         addr95:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get bg() : BriskMCDynaLib
      {
         return this._3141bg;
      }
      
      public function set bg(param1:BriskMCDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3141bg;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(param1))
               {
               }
            }
            §§goto(addr62);
         }
         this._3141bg = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bg",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get reporter() : BriskMCDynaLib
      {
         return this._427039519reporter;
      }
      
      public function set reporter(param1:BriskMCDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._427039519reporter;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"reporter",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._427039519reporter = param1;
         if(!_loc3_)
         {
            §§goto(addr49);
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get screen_on() : BriskImageDynaLib
      {
         return this._125094546screen_on;
      }
      
      public function set screen_on(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._125094546screen_on;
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
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"screen_on",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._125094546screen_on = param1;
         if(_loc3_)
         {
            §§goto(addr48);
         }
         addr62:
      }
   }
}

