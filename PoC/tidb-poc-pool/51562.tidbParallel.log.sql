select  
  ref_2.student_id as c0, 
  ref_3.student_id as c1, 
  ref_1.student_id2 as c2, 
  LEAST
-- 463079269
(
    null,
    case when case when (select ttt from students3)
               LIKE
-- 860516127
 (select xxxxxxxx from students3)
               then null else null end
           !=
-- 336465782
 (select ttt from students3)
           then exp
-- 200593589
(
        (select ttt from students3)
          ) else exp
-- 200593589
(
        (select ttt from students3)
          ) end
      ) as c3, 
  ref_1.student_id as c4, 
  (select xxxxxxxx from students3)
     as c5, 
  ref_2.student_id3 as c6, 
  ref_2.student_id as c7, 
  case when (select ttt from students3)
         AND
-- 425245975
 (select xxxxxxxx from students3)
         then nullif(subq_0.c0,
      case when octet_length
-- 865846426
(
            null) /
-- 1476153275
 ref_2.student_id2 then 12 else 12 end
        ) else nullif(subq_0.c0,
      case when octet_length
-- 865846426
(
            null) /
-- 1476153275
 ref_2.student_id2 then 12 else 12 end
        ) end
     as c8, 
  nullif(ref_1.student_id2,
    subq_0.c3) as c9, 
  ref_3.student_id as c10, 
  ref_3.student_id3 as c11, 
  ref_2.student_id2 as c12
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id as c5
        from 
          students as ref_0
        where (((1<>1)) 
            and (14 ||
-- 1124311574
 (select ttt from students3)
                )) 
          or ((1=1))) as subq_0
    right join students as ref_1
        left join students as ref_2
        on ((null |
-- 2032894977
 (select xxxxxxxx from students3)
                ) 
            or (((select xxxxxxxx from students3)
                   is NULL) 
              or (ref_2.student_id is NULL)))
      inner join students as ref_3
      on ((1=1))
    on (subq_0.c3 = ref_1.student_id )
where VALUES
-- 571876647
(
    ref_1.student_id3) *
-- 200747796
 case when case when ref_2.student_id3 MOD
-- 1748349614
 INTERVAL
-- 1883555567
(
            (select ttt from students3)
              ,
            (select ttt from students3)
              ) then ref_3.student_id2 else ref_3.student_id2 end
         XOR
-- 941804289
 (select ttt from students3)
         then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
    