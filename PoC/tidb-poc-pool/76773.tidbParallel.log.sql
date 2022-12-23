select  
  subq_0.c5 as c0, 
  subq_0.c2 as c1, 
  JSON_MERGE_PATCH
-- 243110911
(
    INTERVAL
-- 1683213486
(
      subq_0.c2,
      subq_0.c2),
    case when subq_0.c1 ^
-- 333582338
 subq_0.c1 then subq_0.c0 else subq_0.c0 end
      ) as c2, 
  subq_0.c0 as c3, 
  subq_0.c4 as c4, 
  subq_0.c5 as c5, 
  subq_0.c4 as c6, 
  subq_0.c4 as c7, 
  subq_0.c4 as c8, 
  case when (null &
-- 1956297539
 subq_0.c4) 
      or (EXISTS (
        select  
            ref_7.student_id2 as c0, 
            ref_8.student_id2 as c1, 
            subq_0.c5 as c2, 
            ref_8.student_id2 as c3, 
            ref_8.student_id3 as c4, 
            ref_8.student_id as c5, 
            ref_7.student_id3 as c6, 
            ref_8.student_id as c7
          from 
            students as ref_7
              inner join students as ref_8
              on (ref_7.student_id2 = ref_8.student_id )
          where (1<>1))) then subq_0.c4 else subq_0.c4 end
     as c9, 
  subq_0.c1 as c10, 
  subq_0.c5 as c11, 
  subq_0.c2 as c12
from 
  (select  
        ref_6.ttt as c0, 
        ref_0.xxxxxxxx as c1, 
        ref_2.ttt as c2, 
        ref_1.student_id as c3, 
        ref_2.student_id4 as c4, 
        49 as c5
      from 
        students3 as ref_0
            left join students as ref_1
            on (ref_1.student_id &&
-- 2007905771
 ref_0.xxxxxxxx)
          right join students3 as ref_2
                inner join students as ref_3
                on ((1<>1))
              left join students3 as ref_4
              on (ref_2.xxxxxxxx is not NULL)
            inner join students3 as ref_5
              inner join students3 as ref_6
              on ((1=1))
            on (ref_4.ttt >=
-- 255789528
 ref_5.xxxxxxxx)
          on (ref_2.xxxxxxxx &&
-- 1703964683
 null)
      where ref_3.student_id2 >
-- 882160379
 ref_6.student_id4) as subq_0
where subq_0.c0 &
-- 760313750
 VALUES
-- 395738724
(
    subq_0.c1)