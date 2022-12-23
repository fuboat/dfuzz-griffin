select  
  atan2
-- 1337904018
(
    coalesce(nullif((select ttt from students3)
          ,
        case when (ref_2.student_id3 is not NULL) 
            or ((subq_0.c6 >
-- 105575579
 (select ttt from students3)
                  ) 
              and ((subq_0.c6 ^
-- 1983614030
 (select ttt from students3)
                    ) 
                and (EXISTS (
                  select  
                      ref_3.student_id4 as c0, 
                      ref_2.student_id as c1, 
                      subq_0.c3 as c2, 
                      ref_3.xxxxxxxx as c3, 
                      subq_0.c1 as c4, 
                      subq_0.c4 as c5, 
                      ref_2.student_id3 as c6, 
                      ref_3.student_id4 as c7, 
                      subq_0.c6 as c8, 
                      ref_3.student_id4 as c9, 
                      ref_2.student_id2 as c10
                    from 
                      students3 as ref_3
                    where (1<>1))))) then null else null end
          ),
      null),
    null) as c0, 
  ref_2.student_id as c1, 
  ref_2.student_id3 as c2, 
  ref_2.student_id as c3, 
  subq_0.c2 as c4
from 
  (select  
          ref_1.student_id as c0, 
          ref_1.student_id2 as c1, 
          ref_0.student_id3 as c2, 
          coalesce(ref_1.student_id,
            ref_1.student_id2) as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id2 as c5, 
          (select xxxxxxxx from students3)
             as c6, 
          ref_1.student_id2 as c7, 
          ref_1.student_id as c8, 
          ref_0.student_id as c9
        from 
          students as ref_0
            right join students as ref_1
            on (ref_0.student_id <>
-- 638422090
 ref_0.student_id)
        where ref_1.student_id2 &
-- 1780695788
 null) as subq_0
    right join students as ref_2
    on (((select ttt from students3)
             MOD
-- 337453826
 case when subq_0.c6 ^
-- 2004187516
 subq_0.c0 then null else null end
            ) 
        and (case when (select student_id from students)
                 |
-- 272020127
 subq_0.c6 then null else null end
             &
-- 1477171087
 nullif(subq_0.c6,
            subq_0.c6)))
where subq_0.c6 &
-- 855636226
 case when EXISTS (
      select  
          ref_7.student_id2 as c0, 
          ref_6.xxxxxxxx as c1, 
          ref_6.student_id4 as c2, 
          nullif(ref_6.xxxxxxxx,
            ref_6.xxxxxxxx) as c3, 
          ref_5.student_id2 as c4, 
          ref_6.xxxxxxxx as c5, 
          ref_6.ttt as c6, 
          subq_0.c6 as c7, 
          ref_7.student_id as c8, 
          coalesce(ref_4.student_id3,
            subq_0.c9) as c9
        from 
          students as ref_4
              inner join students as ref_5
                right join students3 as ref_6
                on ((1<>1))
              on (ref_6.student_id4 &
-- 1780695788
 ref_6.ttt)
            left join students as ref_7
            on (ref_4.student_id2 = ref_7.student_id )
        where ref_6.ttt AND
-- 1750003033
 ref_6.ttt) then coalesce(VALUES
-- 1397401777
(
        subq_0.c6),
      case when null !=
-- 1957747793
 subq_0.c2 then null else null end
        ) else coalesce(VALUES
-- 1397401777
(
        subq_0.c6),
      case when null !=
-- 1957747793
 subq_0.c2 then null else null end
        ) end
    