package as3isolib.display
{
   import as3isolib.core.IsoDisplayObject;
   import as3isolib.core.as3isolib_internal;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import mx.core.IFactory;
   
   use namespace as3isolib_internal;
   
   public class IsoSprite extends IsoDisplayObject
   {
      protected var spritesArray:Array;
      
      protected var actualSpriteObjects:Array;
      
      as3isolib_internal var bSpritesInvalidated:Boolean = false;
      
      public function IsoSprite(param1:Object = null)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.spritesArray = [];
            if(!(_loc2_ && Boolean(this)))
            {
               this.actualSpriteObjects = [];
               if(_loc2_)
               {
               }
            }
            §§goto(addr46);
         }
         super(param1);
         addr46:
      }
      
      public function get sprites() : Array
      {
         return this.spritesArray;
      }
      
      public function set sprites(param1:Array) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(this.spritesArray != param1)
            {
               if(_loc3_)
               {
                  this.spritesArray = param1;
                  if(_loc3_ || _loc3_)
                  {
                     this.as3isolib_internal::bSpritesInvalidated = true;
                  }
               }
            }
         }
      }
      
      public function get actualSprites() : Array
      {
         return this.actualSpriteObjects.slice();
      }
      
      public function invalidateSkins() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.as3isolib_internal::bSpritesInvalidated = true;
         }
      }
      
      public function invalidateSprites() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            this.as3isolib_internal::bSpritesInvalidated = true;
         }
      }
      
      override public function get isInvalidated() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(Boolean(as3isolib_internal::bPositionInvalidated));
            if(!(_loc2_ && Boolean(this)))
            {
               if(!§§pop())
               {
                  if(_loc1_ || _loc1_)
                  {
                  }
               }
               §§goto(addr46);
            }
            §§pop();
         }
         §§push(this.as3isolib_internal::bSpritesInvalidated);
         if(!_loc2_)
         {
            §§push(§§pop());
         }
         addr46:
         return §§pop();
      }
      
      override protected function renderLogic(param1:Boolean = true) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            if(this.as3isolib_internal::bSpritesInvalidated)
            {
               if(_loc2_)
               {
                  this.renderSprites();
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr49);
               }
            }
            §§goto(addr46);
         }
         this.as3isolib_internal::bSpritesInvalidated = false;
         if(!_loc3_)
         {
            addr46:
            super.renderLogic(param1);
            §§goto(addr49);
         }
         addr49:
      }
      
      protected function renderSprites() : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc1_:Object = null;
         var _loc2_:Bitmap = null;
         var _loc3_:DisplayObject = null;
         if(!(_loc7_ && Boolean(_loc2_)))
         {
            this.actualSpriteObjects = [];
         }
         do
         {
            if(mainContainer.numChildren <= 0)
            {
               if(!(_loc7_ && Boolean(_loc3_)))
               {
                  break;
               }
               §§goto(addr240);
            }
            mainContainer.removeChildAt(0);
         }
         while(!_loc7_);
         
         var _loc4_:int = 0;
         if(_loc6_ || Boolean(_loc3_))
         {
            var _loc5_:* = this.spritesArray;
            loop1:
            while(true)
            {
               for each(_loc1_ in _loc5_)
               {
                  if(!(_loc7_ && Boolean(this)))
                  {
                     §§push(_loc1_ is BitmapData);
                     if(!_loc7_)
                     {
                        if(!§§pop())
                        {
                           §§push(_loc1_ is DisplayObject);
                           if(_loc6_ || Boolean(this))
                           {
                           }
                           addr202:
                           if(!§§pop())
                           {
                              break loop1;
                           }
                           if(!_loc7_)
                           {
                              _loc3_ = DisplayObject(IFactory(_loc1_).newInstance());
                              addr205:
                              if(_loc6_)
                              {
                                 mainContainer.addChild(_loc3_);
                                 if(!_loc7_)
                                 {
                                    this.actualSpriteObjects.push(_loc3_);
                                 }
                              }
                           }
                           continue loop1;
                        }
                        if(_loc7_)
                        {
                           addr141:
                           this.actualSpriteObjects.push(_loc1_);
                           if(!(_loc7_ && Boolean(this)))
                           {
                              continue loop1;
                           }
                        }
                        addr171:
                        _loc3_ = DisplayObject(new _loc1_());
                        if(_loc6_ || Boolean(_loc1_))
                        {
                           mainContainer.addChild(_loc3_);
                           if(!(_loc7_ && Boolean(_loc3_)))
                           {
                              this.actualSpriteObjects.push(_loc3_);
                           }
                        }
                        continue loop1;
                     }
                     if(§§pop())
                     {
                        if(!_loc7_)
                        {
                           mainContainer.addChild(DisplayObject(_loc1_));
                           if(_loc6_ || Boolean(_loc1_))
                           {
                           }
                        }
                        §§goto(addr141);
                     }
                     else
                     {
                        §§push(_loc1_ is Class);
                        if(!(_loc7_ && Boolean(this)))
                        {
                           if(§§pop())
                           {
                              if(_loc6_ || Boolean(_loc3_))
                              {
                                 §§goto(addr171);
                              }
                           }
                           else
                           {
                              §§push(_loc1_ is IFactory);
                           }
                        }
                        §§goto(addr202);
                     }
                  }
                  _loc2_ = new Bitmap(BitmapData(_loc1_));
                  if(!_loc7_)
                  {
                     _loc2_.cacheAsBitmap = true;
                     if(_loc6_)
                     {
                     }
                     addr108:
                     continue loop1;
                  }
                  mainContainer.addChild(_loc2_);
                  if(_loc6_)
                  {
                     this.actualSpriteObjects.push(_loc2_);
                  }
                  §§goto(addr108);
               }
            }
            throw new Error("skin asset is not of the following types: BitmapData, DisplayObject, ISpriteAsset, IFactory or Class cast as DisplayOject.");
         }
         addr240:
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super.createChildren();
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr45);
         }
         mainContainer = new MovieClip();
         if(!_loc1_)
         {
            attachMainContainerEventListeners();
         }
         addr45:
      }
   }
}

