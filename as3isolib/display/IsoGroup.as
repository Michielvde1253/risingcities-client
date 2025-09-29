package as3isolib.display
{
   import as3isolib.bounds.IBounds;
   import as3isolib.bounds.PrimitiveBounds;
   import as3isolib.bounds.SceneBounds;
   import as3isolib.core.IIsoDisplayObject;
   import as3isolib.core.IsoDisplayObject;
   import as3isolib.core.as3isolib_internal;
   import as3isolib.display.renderers.ISceneLayoutRenderer;
   import as3isolib.display.renderers.SimpleSceneLayoutRenderer;
   import as3isolib.display.scene.IIsoScene;
   import flash.display.DisplayObjectContainer;
   
   use namespace as3isolib_internal;
   
   public class IsoGroup extends IsoDisplayObject implements IIsoScene
   {
      private var bSizeSetExplicitly:Boolean;
      
      public var renderer:ISceneLayoutRenderer;
      
      public function IsoGroup(param1:Object = null)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.renderer = new SimpleSceneLayoutRenderer();
            if(_loc2_)
            {
            }
            §§goto(addr24);
         }
         super(param1);
         addr24:
      }
      
      public function get hostContainer() : DisplayObjectContainer
      {
         return null;
      }
      
      public function set hostContainer(param1:DisplayObjectContainer) : void
      {
      }
      
      public function get invalidatedChildren() : Array
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc1_:Array = null;
         var _loc2_:IIsoDisplayObject = null;
         for each(_loc2_ in children)
         {
            if(_loc6_)
            {
               if(!_loc2_.isInvalidated)
               {
                  continue;
               }
               if(!_loc6_)
               {
                  continue;
               }
            }
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      override public function get isoBounds() : IBounds
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr40);
         }
         addr40:
         if(!this.bSizeSetExplicitly)
         {
            §§push(new SceneBounds(this));
         }
         new PrimitiveBounds(this);
         return §§pop();
      }
      
      override public function set width(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            super.width = param1;
            if(_loc3_)
            {
            }
            §§goto(addr31);
         }
         this.bSizeSetExplicitly = !isNaN(param1);
         addr31:
      }
      
      override public function set length(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            super.length = param1;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr43);
         }
         this.bSizeSetExplicitly = !isNaN(param1);
         addr43:
      }
      
      override public function set height(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            super.height = param1;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr44);
         }
         this.bSizeSetExplicitly = !isNaN(param1);
         addr44:
      }
      
      override protected function renderLogic(param1:Boolean = true) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.renderLogic(param1);
            if(!_loc2_)
            {
               if(as3isolib_internal::bIsInvalidated)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     if(!this.bSizeSetExplicitly)
                     {
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                     addr63:
                     §§push(this.renderer);
                     if(_loc3_)
                     {
                        if(!§§pop())
                        {
                           if(_loc3_)
                           {
                           }
                        }
                        addr76:
                        §§push(this.renderer);
                     }
                     §§pop().renderScene(this);
                     if(_loc2_)
                     {
                     }
                  }
                  this.renderer = new SimpleSceneLayoutRenderer();
                  if(_loc3_)
                  {
                     §§goto(addr76);
                  }
               }
               §§goto(addr85);
            }
            this.calculateSizeFromChildren();
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr63);
            }
            §§goto(addr76);
         }
         as3isolib_internal::bIsInvalidated = false;
         addr85:
      }
      
      protected function calculateSizeFromChildren() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:IBounds = new SceneBounds(this);
         if(_loc2_ || Boolean(_loc1_))
         {
            as3isolib_internal::isoWidth = _loc1_.width;
            if(_loc2_ || _loc2_)
            {
               as3isolib_internal::isoLength = _loc1_.length;
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr65);
         }
         as3isolib_internal::isoHeight = _loc1_.height;
         addr65:
      }
   }
}

