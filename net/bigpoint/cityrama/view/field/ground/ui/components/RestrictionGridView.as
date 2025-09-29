package net.bigpoint.cityrama.view.field.ground.ui.components
{
   import as3isolib.display.IsoGroup;
   import as3isolib.display.primitive.IsoRectangle;
   import as3isolib.enum.IsoOrientation;
   import as3isolib.graphics.BitmapFill;
   import com.greensock.TweenMax;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGroundRestrictionDTO;
   
   public class RestrictionGridView extends IsoGroup
   {
      public static const RED:uint = 4294901760;
      
      public static const WHITE:uint = 4289374890;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         RED = 4294901760;
         if(_loc2_ || RestrictionGridView)
         {
         }
         §§goto(addr41);
      }
      
      public static const GREEN:uint = 4278255414;
      
      if(_loc2_)
      {
         WHITE = 4289374890;
      }
      addr41:
      
      private var _sourceRestrictions:Vector.<ConfigGroundRestrictionDTO>;
      
      private var _tileSize:Number;
      
      private var _maxSize:Rectangle;
      
      private var smallHeatMapBData:BitmapData;
      
      private var _restrictionRect:IsoRectangle;
      
      private var _restrictionFill:BitmapFill;
      
      public function RestrictionGridView(param1:Number, param2:Rectangle)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            super();
            if(_loc4_ || Boolean(this))
            {
               this._tileSize = param1;
               if(_loc4_ || _loc3_)
               {
               }
               §§goto(addr67);
            }
            this._maxSize = param2;
            if(!(_loc3_ && Boolean(param2)))
            {
               this.container.alpha = 0.3;
               if(_loc3_)
               {
               }
            }
            §§goto(addr67);
         }
         this.buildMap();
         addr67:
      }
      
      public function setSource(param1:Vector.<ConfigGroundRestrictionDTO>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._sourceRestrictions = param1;
            if(_loc2_ || _loc2_)
            {
               this.buildMap();
               if(_loc3_)
               {
               }
            }
            §§goto(addr43);
         }
         this.removeAllChildren();
         addr43:
      }
      
      public function set visible(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.container.visible = param1;
         }
      }
      
      private function buildMap() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.smallHeatMapBData = new BitmapData(this._maxSize.width + this._maxSize.x,this._maxSize.height + this._maxSize.y,true,16777215);
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr67);
         }
         this.smallHeatMapBData.lock();
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr67);
         }
         addr67:
         this.smallHeatMapBData.unlock();
      }
      
      public function addTile(param1:int, param2:int, param3:Number = 4278255414) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!(_loc5_ && Boolean(param1)))
         {
            this.smallHeatMapBData.setPixel32(param1,param2,param3);
            if(_loc5_ && Boolean(this))
            {
            }
            §§goto(addr63);
         }
         TweenMax.killDelayedCallsTo(this.updateView);
         if(_loc4_ || Boolean(param2))
         {
            TweenMax.delayedCall(0.1,this.updateView);
         }
         addr63:
      }
      
      private function updateView() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc1_))
         {
            this.removeAllChildren();
            if(!_loc3_)
            {
               this._restrictionRect = new IsoRectangle();
               if(_loc3_)
               {
               }
               §§goto(addr102);
            }
         }
         §§push(this._restrictionRect);
         if(_loc2_)
         {
            addr83:
            §§push(this._maxSize.width * this._tileSize);
            if(_loc2_)
            {
               §§push(this._maxSize.height * this._tileSize);
               if(!_loc3_)
               {
                  addr90:
                  §§push(0);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§pop().setSize(§§pop(),§§pop(),§§pop());
                     if(_loc2_ || _loc3_)
                     {
                        §§push(this._restrictionRect);
                        if(_loc2_)
                        {
                        }
                        §§goto(addr100);
                     }
                     addr98:
                     addr100:
                     §§pop().strokes = [];
                     addr102:
                     var _loc1_:Matrix = new Matrix();
                     if(_loc2_)
                     {
                        _loc1_.scale(this._tileSize,this._tileSize);
                        if(_loc2_)
                        {
                           this._restrictionFill = new BitmapFill(this.smallHeatMapBData,IsoOrientation.XY,_loc1_);
                           if(!_loc3_)
                           {
                              this._restrictionRect.fills = [this._restrictionFill];
                              if(_loc3_ && Boolean(this))
                              {
                              }
                           }
                           addChild(this._restrictionRect);
                        }
                     }
                     return;
                     §§push(this._restrictionRect);
                  }
                  §§pop().moveTo(§§pop(),§§pop(),§§pop());
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     §§goto(addr98);
                  }
                  §§goto(addr102);
               }
               addr89:
               §§goto(addr90);
               §§push(0);
            }
            §§goto(addr89);
            §§push(this._maxSize.y * this._tileSize);
         }
         §§goto(addr83);
         §§push(this._maxSize.x * this._tileSize);
      }
      
      public function set maxSize(param1:Rectangle) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._maxSize = param1;
         }
      }
   }
}

