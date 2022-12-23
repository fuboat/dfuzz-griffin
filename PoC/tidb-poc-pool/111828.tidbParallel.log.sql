select  
  subq_1.c0 as c0, 
  subq_1.c0 as c1, 
  nullif(ref_1.student_id2,
    100) as c2, 
  ref_1.student_id as c3, 
  ref_1.student_id3 as c4, 
  subq_1.c3 as c5, 
  nullif(nullif(subq_1.c2,
      subq_0.c11),
    subq_0.c3) as c6, 
  subq_1.c0 as c7, 
  subq_0.c8 as c8, 
  subq_0.c5 as c9, 
  subq_1.c3 as c10, 
  ref_1.student_id2 as c11, 
  subq_1.c1 as c12, 
  nullif(case when (subq_1.c2 is NULL) 
        and (null ^
-- 1942973942
 subq_0.c8) then subq_1.c1 else subq_1.c1 end
      ,
    subq_0.c12) as c13
from 
  (select  
            ref_0.student_id as c0, 
            ref_0.student_id3 as c1, 
            ref_0.student_id as c2, 
            ref_0.student_id2 as c3, 
            ref_0.student_id as c4, 
            ref_0.student_id3 as c5, 
            ref_0.student_id as c6, 
            ref_0.student_id as c7, 
            (select ttt from students3)
               as c8, 
            ref_0.student_id as c9, 
            ref_0.student_id2 as c10, 
            ref_0.student_id3 as c11, 
            ref_0.student_id as c12
          from 
            students as ref_0
          where ref_0.student_id3 |
-- 799009241
 (select xxxxxxxx from students3)
              ) as subq_0
      inner join students as ref_1
      on (ref_1.student_id2 LIKE
-- 527271028
 null)
    inner join (select  
          ref_5.student_id3 as c0, 
          ref_5.student_id3 as c1, 
          ref_3.student_id4 as c2, 
          ref_2.student_id as c3, 
          ref_6.student_id2 as c4
        from 
          students as ref_2
              inner join students3 as ref_3
              on (ref_2.student_id ^
-- 214472154
 ref_3.xxxxxxxx)
            right join students as ref_4
              left join students as ref_5
                  right join students as ref_6
                  on ((1=1))
                left join students as ref_7
                on (ref_6.student_id = ref_7.student_id )
              on (ref_7.student_id2 LIKE
-- 527271028
 null)
            on (ref_2.student_id = ref_4.student_id )
        where ref_4.student_id2 *
-- 674087531
 VALUES
-- 1058725017
(
            ref_5.student_id3)) as subq_1
    on (ref_1.student_id3 = subq_1.c0 )
where EXISTS (
  select  
      ref_1.student_id2 as c0, 
      subq_1.c1 as c1, 
      ref_1.student_id as c2, 
      ref_8.xxxxxxxx as c3, 
      subq_1.c0 as c4, 
      ref_8.ttt as c5
    from 
      students3 as ref_8
    where (ref_8.ttt <>
-- 1909757532
 subq_0.c3) 
      or ((subq_0.c6 is not NULL) 
        and (ref_8.xxxxxxxx <>
-- 727393098
 ref_8.xxxxxxxx)))