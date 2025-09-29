package net.bigpoint.util
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsGlobalVariables;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeLoadServiceDynamic;
   
   public class RisingBitmap extends Bitmap
   {
      private var _preloader:ImagePreloaderSmall;
      
      private var _libName:String;
      
      private var _assetName:String;
      
      private var _frameName:String;
      
      private var _centerWidth:Boolean = false;
      
      private var _centerHeight:Boolean = false;
      
      public function RisingBitmap(param1:String, param2:String, param3:String = null, param4:Boolean = false, param5:Boolean = false)
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         if(!_loc7_)
         {
            super();
            if(_loc6_ || Boolean(this))
            {
               this._assetName = param2;
               if(_loc6_)
               {
                  this._libName = param1;
                  if(_loc6_)
                  {
                     this._frameName = param3;
                     if(_loc6_)
                     {
                        this._centerWidth = param4;
                        if(_loc6_ || Boolean(this))
                        {
                        }
                     }
                     §§goto(addr70);
                  }
               }
               this._centerHeight = param5;
               if(_loc7_)
               {
               }
               §§goto(addr70);
            }
         }
         this.init();
         addr70:
      }
      
      private function init(param1:Event = null) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:DisplayObject = null;
         var _loc4_:BitmapData = null;
         var _loc5_:Bitmap = null;
         var _loc2_:FileRuntimeLoadServiceDynamic = FileRuntimeLoadServiceDynamic.getInstance();
         if(!_loc6_)
         {
            if(!_loc2_.libAllReadyLoaded(this._libName))
            {
               if(_loc7_)
               {
                  _loc2_.addEventListener(this._assetName,this.init);
                  if(!(_loc6_ && Boolean(param1)))
                  {
                     _loc2_.checkSWFArrayLoaded([this._libName],this._assetName);
                     if(_loc7_ || Boolean(param1))
                     {
                        this._preloader = new ImagePreloaderSmall();
                        if(!_loc6_)
                        {
                           §§push(this._preloader);
                           if(_loc7_ || Boolean(_loc2_))
                           {
                              _loc3_ = §§pop() as DisplayObject;
                              _loc4_ = new BitmapData(_loc3_.width,_loc3_.height,true,0);
                              _loc4_.lock();
                              if(_loc7_)
                              {
                                 _loc4_.draw(_loc3_);
                                 if(_loc7_ || Boolean(param1))
                                 {
                                    _loc4_.unlock();
                                    if(_loc7_ || Boolean(param1))
                                    {
                                    }
                                    §§goto(addr165);
                                 }
                                 §§goto(addr122);
                              }
                              §§push(this._centerWidth);
                              if(_loc7_)
                              {
                                 if(§§pop())
                                 {
                                    if(!_loc6_)
                                    {
                                       addr122:
                                       §§push(this);
                                       §§push(-_loc4_.width);
                                       if(_loc7_ || Boolean(this))
                                       {
                                          §§push(§§pop() / 2);
                                       }
                                       §§pop().x = §§pop();
                                       if(_loc7_ || Boolean(_loc3_))
                                       {
                                          addr143:
                                          if(this._centerHeight)
                                          {
                                             if(!_loc6_)
                                             {
                                                §§push(this);
                                                §§push(-_loc4_.height);
                                                if(!(_loc6_ && Boolean(this)))
                                                {
                                                   §§push(§§pop() / 2);
                                                }
                                                §§pop().y = §§pop();
                                             }
                                             §§goto(addr165);
                                          }
                                       }
                                       this.bitmapData = _loc4_;
                                       addr165:
                                       return;
                                    }
                                 }
                              }
                              §§goto(addr143);
                           }
                        }
                     }
                  }
                  §§goto(addr203);
               }
               addr195:
               _loc2_.removeEventListener(this._assetName,this.init);
               if(!_loc6_)
               {
                  §§goto(addr203);
               }
               §§goto(addr206);
            }
            else
            {
               §§push(this._preloader);
            }
            if(§§pop() != null)
            {
               if(_loc6_ && Boolean(_loc3_))
               {
               }
               §§goto(addr206);
            }
            §§goto(addr195);
         }
         this._preloader = null;
         if(!(_loc6_ && Boolean(_loc2_)))
         {
            §§goto(addr195);
         }
         addr203:
         if(this._frameName)
         {
            addr206:
            _loc5_ = _loc2_.getBitmap(this._assetName,this._frameName,true,true);
            _loc3_ = _loc5_ as DisplayObject;
            _loc4_ = new BitmapData(_loc3_.width,_loc3_.height,true,0);
            _loc4_.lock();
            if(!_loc6_)
            {
               _loc4_.draw(_loc3_);
               if(_loc7_)
               {
               }
            }
            _loc4_.unlock();
            if(_loc7_)
            {
               §§push(this._centerWidth);
               if(_loc7_)
               {
                  if(§§pop())
                  {
                     if(!(_loc6_ && Boolean(_loc2_)))
                     {
                        §§push(this);
                        §§push(-_loc4_.width);
                        if(_loc7_ || Boolean(_loc2_))
                        {
                           §§push(§§pop() / 2);
                        }
                        §§pop().x = §§pop();
                        if(_loc6_)
                        {
                        }
                     }
                  }
                  §§push(this._centerHeight);
               }
               if(§§pop())
               {
                  if(_loc7_ || Boolean(param1))
                  {
                  }
                  addr347:
                  dispatchEvent(new Event(Event.COMPLETE));
               }
               addr303:
               this.bitmapData = _loc4_;
               if(_loc7_ || Boolean(_loc3_))
               {
                  §§push(this);
                  if(!_loc6_)
                  {
                     addr339:
                     §§push(OptionsGlobalVariables.getInstance().highQuality);
                     if(!_loc6_)
                     {
                        if(§§pop())
                        {
                           §§push(true);
                        }
                     }
                     §§pop().smoothing = §§pop();
                     if(_loc6_ && Boolean(param1))
                     {
                     }
                  }
                  §§push(false);
                  if(_loc7_ || Boolean(param1))
                  {
                  }
                  §§goto(addr339);
               }
               §§goto(addr347);
            }
            §§push(this);
            §§push(-_loc4_.height);
            if(_loc7_ || Boolean(_loc2_))
            {
               §§push(§§pop() / 2);
            }
            §§pop().y = §§pop();
            if(!(_loc6_ && Boolean(this)))
            {
               §§goto(addr303);
            }
         }
      }
   }
}

