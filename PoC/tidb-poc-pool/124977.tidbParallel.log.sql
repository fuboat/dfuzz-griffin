WITH 
jennifer_0 AS (select  
    case when EXISTS (
        select  
            ref_3.ttt as c0, 
            ref_2.ttt as c1, 
            ref_2.ttt as c2, 
            ref_2.xxxxxxxx as c3, 
            (select student_id from students)
               as c4, 
            ref_2.student_id4 as c5, 
            ref_2.student_id4 as c6
          from 
            students3 as ref_2
              inner join students3 as ref_3
              on ((ref_2.ttt <=
-- 721842339
 subq_0.c2) 
                  and (ref_3.student_id4 is NULL))
          where ref_3.ttt &
-- 962672025
 subq_0.c3) then subq_0.c3 else subq_0.c3 end
       as c0, 
    subq_0.c5 as c1, 
    subq_0.c0 as c2, 
    subq_0.c1 as c3, 
    subq_0.c1 as c4, 
    case when subq_0.c5 OR
-- 1712266541
 case when subq_0.c6 ^
-- 222680517
 subq_0.c2 then subq_0.c5 else subq_0.c5 end
           then subq_0.c0 else subq_0.c0 end
       as c5, 
    coalesce(subq_0.c2,
      subq_0.c2) as c6, 
    subq_0.c0 as c7, 
    subq_0.c5 as c8
  from 
    (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.student_id4 as c1, 
          ref_0.ttt as c2, 
          ref_0.xxxxxxxx as c3, 
          (select student_id from students)
             as c4, 
          case when EXISTS (
              select  
                  ref_1.student_id4 as c0
                from 
                  students3 as ref_1
                where (1<>1)) then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
             as c5, 
          ref_0.student_id4 as c6
        from 
          students3 as ref_0
        where ((ref_0.student_id4 =
-- 518873579
 ref_0.student_id4) 
            or ((ref_0.student_id4 is not NULL) 
              and (((1<>1)) 
                and ((1<>1))))) 
          and (ref_0.student_id4 AND
-- 1319146885
 ref_0.ttt)) as subq_0
  where subq_0.c1 <>
-- 983866662
 null)
select  
    ref_5.student_id3 as c0, 
    (select student_id4 from students3)
       as c1, 
    (select student_id3 from students)
       as c2, 
    ref_7.c3 as c3, 
    ref_4.ttt as c4, 
    ref_6.student_id4 as c5, 
    ref_6.xxxxxxxx as c6, 
    ref_4.ttt as c7, 
    (select xxxxxxxx from students3)
       as c8, 
    ref_5.student_id3 as c9, 
    68 as c10
  from 
    students3 as ref_4
          left join students as ref_5
          on ((ref_4.xxxxxxxx /
-- 2120757938
 ref_5.student_id) 
              and (((ref_5.student_id2 &
-- 317497243
 ref_5.student_id2) 
                  or (ref_5.student_id2 OR
-- 419186726
 ref_5.student_id)) 
                and (70 is NULL)))
        inner join students3 as ref_6
        on (ref_5.student_id3 = ref_6.student_id4 )
      left join jennifer_0 as ref_7
      on ((1=1))
  where ((1=1)) 
    and (ref_7.c3 XOR
-- 1531673052
 VALUES
-- 158526843
(
        ref_7.c3))
